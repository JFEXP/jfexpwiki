import { extractFacts } from '../public/semantic.js';
import { SEED_SPACES, SEED_PAGES } from '../public/seed.js';
import SCHEMA from '../schema.sql';

// ── Initialisation automatique de la base (aucune commande à lancer) ──
// Au premier appel de chaque instance : crée les tables manquantes (schéma idempotent),
// remplit le contenu de démarrage si la base est vide, recalcule les faits si besoin.
let dbReady = null;
function ensureDb(env) {
  if (!dbReady) dbReady = initDb(env).catch((e) => { dbReady = null; throw e; });
  return dbReady;
}
async function runBatches(env, stmts) { for (let i = 0; i < stmts.length; i += 90) await env.DB.batch(stmts.slice(i, i + 90)); }
async function initDb(env) {
  const ddl = SCHEMA.replace(/--[^\n]*/g, '').split(';').map((x) => x.trim()).filter(Boolean);
  await runBatches(env, ddl.map((q) => env.DB.prepare(q)));
  const spaces = await env.DB.prepare('SELECT COUNT(*) AS n FROM spaces').first('n');
  if (!spaces) {
    const st = [];
    for (const s of SEED_SPACES) st.push(env.DB.prepare('INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES (?,?,?,?,?)').bind(s.id, s.name, s.description, s.icon, s.position));
    for (const p of SEED_PAGES) {
      st.push(env.DB.prepare('INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES (?,?,?,?,?,?,?,1,?)').bind(p.slug, p.space_id, p.title, p.body, p.tags, p.visibility, p.owner, p.owner));
      st.push(env.DB.prepare("INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES (?,1,?,?,?,datetime('now'),?,'Création')").bind(p.slug, p.title, p.body, p.tags, p.owner));
      st.push(env.DB.prepare('INSERT INTO pages_fts (slug, title, body, tags) VALUES (?,?,?,?)').bind(p.slug, p.title, p.body, p.tags));
      for (const f of extractFacts(p.body)) st.push(env.DB.prepare('INSERT INTO facts (slug, prop, value) VALUES (?,?,?)').bind(p.slug, f.prop, f.value));
    }
    await runBatches(env, st);
    return;
  }
  const [facts, pages] = await Promise.all([env.DB.prepare('SELECT COUNT(*) AS n FROM facts').first('n'), env.DB.prepare('SELECT COUNT(*) AS n FROM pages').first('n')]);
  if (!facts && pages) {
    const { results } = await env.DB.prepare('SELECT slug, body FROM pages').all();
    await runBatches(env, results.flatMap((r) => extractFacts(r.body).map((f) => env.DB.prepare('INSERT INTO facts (slug, prop, value) VALUES (?,?,?)').bind(r.slug, f.prop, f.value))));
  }
}

// JFEXP Wiki — Worker (API + fichiers). L'interface est servie depuis ./public.
//
// Identité : fournie par Cloudflare Access (en-tête Cf-Access-Authenticated-User-Email).
// Rôles :
//   - membre   : e-mail dans un domaine de INTERNAL_DOMAINS → lit et écrit tout
//   - partenaire : autre e-mail authentifié → lit les pages 'partner' et 'public', n'écrit pas
//   - public   : routes /api/public/* (à ouvrir dans Access plus tard) → pages 'public' uniquement


// ── Suivi : champs et normalisation ──
const ITEM_FIELDS = ['title', 'details', 'domain', 'target', 'kind', 'decision', 'status', 'priority', 'requester', 'assignee', 'duplicate_of', 'source', 'page_slug', 'sensitive'];
const ENUMS = { kind: ['evolution', 'correctif'], decision: ['etude', 'retenu', 'attente', 'refuse'], status: ['a_faire', 'en_cours', 'en_test', 'livre'] };
const stamp = () => new Date().toISOString().replace('T', ' ').slice(0, 19);
function cleanItem(x) {
  const t = (v, n = 200) => String(v ?? '').trim().slice(0, n);
  const out = {
    title: t(x.title, 300), details: t(x.details, 8000), domain: t(x.domain, 40).toUpperCase(), target: t(x.target, 40),
    kind: x.kind, decision: x.decision, status: x.status, priority: t(x.priority, 4).toUpperCase(),
    requester: t(x.requester, 60), assignee: t(x.assignee, 60),
    duplicate_of: Number.isInteger(+x.duplicate_of) && +x.duplicate_of > 0 ? +x.duplicate_of : null,
    source: t(x.source, 120), page_slug: t(x.page_slug, 80), sensitive: x.sensitive ? 1 : 0,
  };
  for (const [k, v] of Object.entries(ENUMS)) if (!v.includes(out[k])) out[k] = v[0];
  return out;
}

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), {
    status,
    headers: { 'content-type': 'application/json; charset=utf-8', 'cache-control': 'no-store' },
  });

const err = (message, status = 400) => json({ error: message }, status);

function identify(request, env) {
  const email =
    request.headers.get('Cf-Access-Authenticated-User-Email') ||
    (env.DEV_USER || '');
  if (!email) return { email: '', role: 'anonymous' };
  const domains = (env.INTERNAL_DOMAINS || '')
    .split(',').map((d) => d.trim().toLowerCase()).filter(Boolean);
  const domain = email.split('@')[1]?.toLowerCase() || '';
  const role = domains.length === 0 || domains.includes(domain) ? 'member' : 'partner';
  return { email, role };
}

const visibleFor = (role) =>
  role === 'member' ? ['internal', 'partner', 'public']
  : role === 'partner' ? ['partner', 'public']
  : ['public'];

const slugify = (s) =>
  s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '').slice(0, 80);

const placeholders = (arr) => arr.map(() => '?').join(',');

async function listPages(env, vis) {
  const { results } = await env.DB.prepare(
    `SELECT slug, space_id, title, tags, visibility, owner, version, updated_at, updated_by
       FROM pages WHERE visibility IN (${placeholders(vis)})
       ORDER BY title COLLATE NOCASE`
  ).bind(...vis).all();
  return results;
}

async function getPage(env, slug, vis) {
  return env.DB.prepare(
    `SELECT * FROM pages WHERE slug = ? AND visibility IN (${placeholders(vis)})`
  ).bind(slug, ...vis).first();
}

async function search(env, q, vis) {
  const terms = q.replace(/["'*()^:]/g, ' ').trim().split(/\s+/).filter(Boolean);
  if (!terms.length) return [];
  const match = terms.map((t) => `"${t}"*`).join(' ');
  const { results } = await env.DB.prepare(
    `SELECT p.slug, p.title, p.space_id, p.visibility,
            snippet(pages_fts, 2, '⟦', '⟧', '…', 14) AS excerpt
       FROM pages_fts JOIN pages p ON p.slug = pages_fts.slug
      WHERE pages_fts MATCH ? AND p.visibility IN (${placeholders(vis)})
      ORDER BY rank LIMIT 30`
  ).bind(match, ...vis).all();
  return results;
}

async function savePage(env, slug, input, user, existing) {
  const title = String(input.title || '').trim();
  if (!title) throw new Error('Titre obligatoire');
  const body = String(input.body ?? '');
  const tags = String(input.tags ?? '').split(',').map((t) => t.trim()).filter(Boolean).join(',');
  const visibility = ['internal', 'partner', 'public'].includes(input.visibility) ? input.visibility : 'internal';
  const space = String(input.space_id || existing?.space_id || 'general');
  const owner = String(input.owner || existing?.owner || user.email);
  const note = String(input.note || '').slice(0, 200);

  if (existing && input.base_version && Number(input.base_version) !== existing.version) {
    const e = new Error(`Conflit : la page a été modifiée (version ${existing.version}) depuis votre ouverture.`);
    e.status = 409;
    throw e;
  }
  const version = existing ? existing.version + 1 : 1;
  const now = new Date().toISOString().replace('T', ' ').slice(0, 19);

  const stmts = [
    existing
      ? env.DB.prepare(
          `UPDATE pages SET title=?, body=?, tags=?, visibility=?, space_id=?, owner=?, version=?,
                  updated_at=?, updated_by=? WHERE slug=?`
        ).bind(title, body, tags, visibility, space, owner, version, now, user.email, slug)
      : env.DB.prepare(
          `INSERT INTO pages (slug, space_id, title, body, tags, visibility, owner, version, created_at, updated_at, updated_by)
           VALUES (?,?,?,?,?,?,?,?,?,?,?)`
        ).bind(slug, space, title, body, tags, visibility, owner, version, now, now, user.email),
    env.DB.prepare(
      `INSERT INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note)
       VALUES (?,?,?,?,?,?,?,?)`
    ).bind(slug, version, title, body, tags, now, user.email, note),
    env.DB.prepare(`DELETE FROM pages_fts WHERE slug = ?`).bind(slug),
    env.DB.prepare(`INSERT INTO pages_fts (slug, title, body, tags) SELECT ?, ?, ? || COALESCE((SELECT char(10) || text FROM doc_text WHERE slug = ?), ''), ?`).bind(slug, title, body, slug, tags),
    env.DB.prepare(`DELETE FROM facts WHERE slug = ?`).bind(slug),
    ...extractFacts(body).slice(0, 500).map((f) => env.DB.prepare(`INSERT INTO facts (slug, prop, value) VALUES (?,?,?)`).bind(slug, f.prop.slice(0, 80), f.value.slice(0, 300))),
  ];
  await env.DB.batch(stmts);
  return getPage(env, slug, ['internal', 'partner', 'public']);
}

async function handleApi(request, env, url) {
  const path = url.pathname;
  const method = request.method;
  const isPublic = path.startsWith('/api/public/');
  const user = isPublic ? { email: '', role: 'anonymous' } : identify(request, env);
  if (!isPublic && user.role === 'anonymous') return err('Non authentifié', 401);
  const vis = visibleFor(user.role);
  const p = isPublic ? path.replace('/api/public', '/api') : path;

  if (p === '/api/me') return json(user);

  if (p === '/api/spaces' && method === 'GET') {
    const { results } = await env.DB.prepare(`SELECT * FROM spaces ORDER BY position, name`).all();
    return json(results);
  }

  if (p === '/api/spaces' && method === 'POST') {
    if (user.role !== 'member') return err('Lecture seule', 403);
    const b = await request.json();
    const id = slugify(b.id || b.name || '');
    if (!id || !b.name) return err('Nom obligatoire');
    await env.DB.prepare(`INSERT INTO spaces (id, name, description, icon, position) VALUES (?,?,?,?,?)`)
      .bind(id, b.name, b.description || '', b.icon || '◆', Number(b.position || 99)).run();
    return json({ id }, 201);
  }

  if (p === '/api/pages' && method === 'GET') return json(await listPages(env, vis));

  // Recalcule les faits de chaque page (après une mise à jour du wiki)
  if (p === '/api/reindex' && method === 'POST') {
    if (user.role !== 'member') return err('Réservé aux membres', 403);
    const { results } = await env.DB.prepare('SELECT slug, body FROM pages').all();
    const stmts = [env.DB.prepare('DELETE FROM facts')];
    for (const r of results) for (const f of extractFacts(r.body)) stmts.push(env.DB.prepare('INSERT INTO facts (slug, prop, value) VALUES (?,?,?)').bind(r.slug, f.prop.slice(0, 80), f.value.slice(0, 300)));
    for (let i = 0; i < stmts.length; i += 90) await env.DB.batch(stmts.slice(i, i + 90));
    return json({ pages: results.length, facts: stmts.length - 1 });
  }

  if (p === '/api/facts' && method === 'GET') {
    const { results } = await env.DB.prepare(
      `SELECT f.slug, f.prop, f.value FROM facts f JOIN pages p ON p.slug = f.slug WHERE p.visibility IN (${placeholders(vis)})`
    ).bind(...vis).all();
    return json(results);
  }

  if (p === '/api/search' && method === 'GET') return json(await search(env, url.searchParams.get('q') || '', vis));

  if (p === '/api/recent' && method === 'GET') {
    const { results } = await env.DB.prepare(
      `SELECT slug, title, space_id, updated_at, updated_by, version FROM pages
        WHERE visibility IN (${placeholders(vis)}) ORDER BY updated_at DESC LIMIT 12`
    ).bind(...vis).all();
    return json(results);
  }

  // Export complet (JSON) — pour copie sur réseau fermé ou sauvegarde
  if (p === '/api/export' && method === 'GET') {
    if (user.role !== 'member') return err('Réservé aux membres', 403);
    const [spaces, pages] = await Promise.all([
      env.DB.prepare(`SELECT * FROM spaces ORDER BY position`).all(),
      env.DB.prepare(`SELECT * FROM pages ORDER BY space_id, title`).all(),
    ]);
    return new Response(JSON.stringify({ exported_at: new Date().toISOString(), spaces: spaces.results, pages: pages.results }, null, 2), {
      headers: {
        'content-type': 'application/json; charset=utf-8',
        'content-disposition': `attachment; filename="jfexp-wiki-export-${new Date().toISOString().slice(0, 10)}.json"`,
      },
    });
  }

  if (p === '/api/upload' && method === 'POST') {
    if (user.role !== 'member') return err('Lecture seule', 403);
    const form = await request.formData();
    const file = form.get('file');
    if (!file || typeof file === 'string') return err('Fichier manquant');
    if (file.size > 25 * 1024 * 1024) return err('Fichier trop volumineux (25 Mo max)');
    const safe = file.name.replace(/[^\w.\-]+/g, '_');
    const key = `${new Date().toISOString().slice(0, 7)}/${crypto.randomUUID().slice(0, 8)}-${safe}`;
    await env.FILES.put(key, file.stream(), {
      httpMetadata: { contentType: file.type || 'application/octet-stream' },
      customMetadata: { uploaded_by: user.email },
    });
    return json({ url: `/files/${key}`, name: file.name, type: file.type }, 201);
  }

  // Bibliothèque : texte extrait d'un document, ajouté à l'index de recherche
  const ft = p.match(/^\/api\/pages\/([a-z0-9-]+)\/fulltext$/);
  if (ft && method === 'PUT') {
    if (user.role !== 'member') return err('Lecture seule', 403);
    const page = await env.DB.prepare('SELECT slug, title, body, tags FROM pages WHERE slug=?').bind(ft[1]).first();
    if (!page) return err('Page introuvable', 404);
    const { text = '' } = await request.json();
    const clean = String(text).replace(/\s+/g, ' ').trim().slice(0, 400000);
    await env.DB.batch([
      env.DB.prepare('INSERT INTO doc_text (slug, text) VALUES (?, ?) ON CONFLICT(slug) DO UPDATE SET text = excluded.text').bind(page.slug, clean),
      env.DB.prepare('DELETE FROM pages_fts WHERE slug = ?').bind(page.slug),
      env.DB.prepare('INSERT INTO pages_fts (slug, title, body, tags) VALUES (?,?,?,?)').bind(page.slug, page.title, page.body + '\n' + clean, page.tags),
    ]);
    return json({ slug: page.slug, chars: clean.length });
  }

  const m = p.match(/^\/api\/pages\/([a-z0-9-]+)(\/versions(?:\/(\d+))?)?$/);
  if (m) {
    const slug = m[1];
    const page = await getPage(env, slug, vis);

    if (m[2] === undefined && url.searchParams.has('backlinks')) {
      const { results } = await env.DB.prepare(
        `SELECT slug, title, space_id FROM pages
          WHERE body LIKE ? AND slug != ? AND visibility IN (${placeholders(vis)}) ORDER BY title`
      ).bind(`%[[${slug}]]%`, slug, ...vis).all();
      return json(results);
    }

    if (m[2]) {
      if (!page) return err('Page introuvable', 404);
      if (m[3]) {
        const v = await env.DB.prepare(`SELECT * FROM page_versions WHERE slug=? AND version=?`).bind(slug, Number(m[3])).first();
        return v ? json(v) : err('Version introuvable', 404);
      }
      const { results } = await env.DB.prepare(
        `SELECT version, title, updated_at, updated_by, note FROM page_versions WHERE slug=? ORDER BY version DESC`
      ).bind(slug).all();
      return json(results);
    }

    if (method === 'GET') return page ? json(page) : err('Page introuvable', 404);

    if (method === 'PUT') {
      if (user.role !== 'member') return err('Lecture seule', 403);
      try {
        const existing = await getPage(env, slug, ['internal', 'partner', 'public']);
        return json(await savePage(env, slug, await request.json(), user, existing));
      } catch (e) {
        return err(e.message, e.status || 400);
      }
    }

    if (method === 'DELETE') {
      if (user.role !== 'member') return err('Lecture seule', 403);
      if (!page) return err('Page introuvable', 404);
      await env.DB.batch([
        env.DB.prepare(`DELETE FROM pages WHERE slug=?`).bind(slug),
        env.DB.prepare(`DELETE FROM pages_fts WHERE slug=?`).bind(slug),
        env.DB.prepare(`DELETE FROM facts WHERE slug=?`).bind(slug),
        env.DB.prepare(`DELETE FROM doc_text WHERE slug=?`).bind(slug),
      ]); // l'historique (page_versions) est conservé
      return json({ deleted: slug });
    }
  }

  if (p === '/api/pages' && method === 'POST') {
    if (user.role !== 'member') return err('Lecture seule', 403);
    const b = await request.json();
    let slug = slugify(b.slug || b.title || '');
    if (!slug) return err('Titre obligatoire');
    const exists = await env.DB.prepare(`SELECT slug FROM pages WHERE slug=?`).bind(slug).first();
    if (exists) slug = `${slug}-${crypto.randomUUID().slice(0, 4)}`;
    try {
      return json(await savePage(env, slug, b, user, null), 201);
    } catch (e) {
      return err(e.message, e.status || 400);
    }
  }

  // ── Suivi des développements (membres uniquement) ──
  if (p.startsWith('/api/items')) {
    if (user.role !== 'member') return err('Réservé aux membres', 403);
    const im = p.match(/^\/api\/items(?:\/(\d+))?(\/history)?$/);
    if (p === '/api/items/import' && method === 'POST') {
      const { items = [], mode = 'merge' } = await request.json();
      if (!Array.isArray(items) || items.length > 5000) return err('Import invalide');
      const stmts = [];
      if (mode === 'replace') stmts.push(env.DB.prepare('DELETE FROM items'));
      const now = stamp();
      for (const raw of items) {
        const it = cleanItem(raw);
        if (!it.title) continue;
        stmts.push(env.DB.prepare(
          `INSERT INTO items (id, ${ITEM_FIELDS.join(', ')}, delivered_at, created_at, updated_at, updated_by)
           VALUES (?, ${ITEM_FIELDS.map(() => '?').join(', ')}, ?, ?, ?, ?)
           ON CONFLICT(id) DO UPDATE SET ${ITEM_FIELDS.map((f) => `${f}=excluded.${f}`).join(', ')}, updated_at=excluded.updated_at, updated_by=excluded.updated_by`
        ).bind(Number.isInteger(raw.id) ? raw.id : null, ...ITEM_FIELDS.map((f) => it[f]), null, now, now, user.email)); // date de livraison inconnue pour un import
      }
      for (let i = 0; i < stmts.length; i += 90) await env.DB.batch(stmts.slice(i, i + 90));
      return json({ imported: stmts.length - (mode === 'replace' ? 1 : 0) });
    }
    if (!im) return err('Route inconnue', 404);
    const id = im[1] ? Number(im[1]) : null;
    if (!id && method === 'GET') {
      const { results } = await env.DB.prepare('SELECT * FROM items ORDER BY id').all();
      return json(results);
    }
    if (!id && method === 'POST') {
      const it = cleanItem(await request.json());
      if (!it.title) return err('Intitulé obligatoire');
      const now = stamp();
      const r = await env.DB.prepare(
        `INSERT INTO items (${ITEM_FIELDS.join(', ')}, delivered_at, created_at, updated_at, updated_by)
         VALUES (${ITEM_FIELDS.map(() => '?').join(', ')}, ?, ?, ?, ?) RETURNING *`
      ).bind(...ITEM_FIELDS.map((f) => it[f]), it.status === 'livre' ? now : null, now, now, user.email).first();
      return json(r, 201);
    }
    const cur = id && await env.DB.prepare('SELECT * FROM items WHERE id=?').bind(id).first();
    if (!cur) return err('Élément introuvable', 404);
    if (im[2]) {
      const { results } = await env.DB.prepare('SELECT * FROM item_history WHERE item_id=? ORDER BY at DESC').bind(id).all();
      return json(results);
    }
    if (method === 'GET') return json(cur);
    if (method === 'PUT') {
      const it = cleanItem({ ...cur, ...(await request.json()) });
      if (!it.title) return err('Intitulé obligatoire');
      const changes = {};
      for (const f of ITEM_FIELDS) if (String(cur[f] ?? '') !== String(it[f] ?? '')) changes[f] = [cur[f], it[f]];
      if (!Object.keys(changes).length) return json(cur);
      const now = stamp();
      const delivered = it.status === 'livre' ? (cur.delivered_at || now) : null;
      const [r] = await env.DB.batch([
        env.DB.prepare(`UPDATE items SET ${ITEM_FIELDS.map((f) => `${f}=?`).join(', ')}, delivered_at=?, updated_at=?, updated_by=? WHERE id=? RETURNING *`)
          .bind(...ITEM_FIELDS.map((f) => it[f]), delivered, now, user.email, id),
        env.DB.prepare('INSERT INTO item_history (item_id, at, by, changes) VALUES (?,?,?,?)').bind(id, now, user.email, JSON.stringify(changes)),
      ]);
      return json(r.results[0]);
    }
    if (method === 'DELETE') {
      await env.DB.batch([
        env.DB.prepare('DELETE FROM items WHERE id=?').bind(id),
        env.DB.prepare('INSERT INTO item_history (item_id, at, by, changes) VALUES (?,?,?,?)').bind(id, stamp(), user.email, JSON.stringify({ supprime: [cur.title, null] })),
      ]);
      return json({ deleted: id });
    }
  }

  return err('Route inconnue', 404);
}

async function serveFile(request, env, url) {
  const user = identify(request, env);
  if (user.role === 'anonymous') return new Response('Non authentifié', { status: 401 });
  const key = decodeURIComponent(url.pathname.slice('/files/'.length));
  const obj = await env.FILES.get(key);
  if (!obj) return new Response('Introuvable', { status: 404 });
  const headers = new Headers();
  obj.writeHttpMetadata(headers);
  headers.set('etag', obj.httpEtag);
  headers.set('cache-control', 'private, max-age=3600');
  return new Response(obj.body, { headers });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.pathname.startsWith('/api/')) {
      try { await ensureDb(env); } catch (e) { return err(`Base de données indisponible : ${e.message}`, 500); }
      return handleApi(request, env, url);
    }
    if (url.pathname.startsWith('/files/')) return serveFile(request, env, url);
    return env.ASSETS.fetch(request);
  },
};
