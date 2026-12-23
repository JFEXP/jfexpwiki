import { marked } from './vendor/marked.esm.js';
import DOMPurify from './vendor/purify.es.mjs';
import { SEED_SPACES, SEED_PAGES, SEED_ITEMS } from './seed.js';
import { viewSuivi, linkedItems, recentDelivered } from './suivi.js';
import { extractFacts, parseAsk, runAsk, buildIndex, CAT_PROP, norm as snorm, propName, splitValues } from './semantic.js';
import { viewLibrary, previewHtml } from './bibliotheque.js';

// ─────────────────────────────────────────────────────────────
//  Accès aux données : API Cloudflare, ou mode démo (navigateur)
// ─────────────────────────────────────────────────────────────
const READER = location.pathname.startsWith('/docs');   // phase 2 : lecture publique

async function http(method, path, body) {
  const opts = { method, headers: {} };
  if (body instanceof FormData) opts.body = body;
  else if (body !== undefined) { opts.body = JSON.stringify(body); opts.headers['content-type'] = 'application/json'; }
  const res = await fetch(path, opts);
  const data = res.headers.get('content-type')?.includes('json') ? await res.json() : null;
  if (!res.ok) throw Object.assign(new Error(data?.error || `Erreur ${res.status}`), { status: res.status });
  return data;
}

const prefix = READER ? '/api/public' : '/api';
const remote = {
  me: () => http('GET', `${prefix}/me`),
  spaces: () => http('GET', `${prefix}/spaces`),
  createSpace: (s) => http('POST', '/api/spaces', s),
  pages: () => http('GET', `${prefix}/pages`),
  recent: () => http('GET', `${prefix}/recent`),
  page: (slug) => http('GET', `${prefix}/pages/${slug}`),
  backlinks: (slug) => http('GET', `${prefix}/pages/${slug}?backlinks`),
  create: (p) => http('POST', '/api/pages', p),
  save: (slug, p) => http('PUT', `/api/pages/${slug}`, p),
  remove: (slug) => http('DELETE', `/api/pages/${slug}`),
  versions: (slug) => http('GET', `/api/pages/${slug}/versions`),
  version: (slug, v) => http('GET', `/api/pages/${slug}/versions/${v}`),
  search: (q) => http('GET', `${prefix}/search?q=${encodeURIComponent(q)}`),
  upload: (file) => { const f = new FormData(); f.append('file', file); return http('POST', '/api/upload', f); },
  exportUrl: () => '/api/export',
  facts: () => http('GET', `${prefix}/facts`),
  reindex: () => http('POST', '/api/reindex'),
  fulltext: (slug, text) => http('PUT', `/api/pages/${slug}/fulltext`, { text }),
  items: () => http('GET', '/api/items'),
  createItem: (it) => http('POST', '/api/items', it),
  saveItem: (id, it) => http('PUT', `/api/items/${id}`, it),
  deleteItem: (id) => http('DELETE', `/api/items/${id}`),
  itemHistory: (id) => http('GET', `/api/items/${id}/history`),
  importItems: (items, mode) => http('POST', '/api/items/import', { items, mode }),
};

// Mode démo : même interface, données en mémoire (+ localStorage si disponible)
function makeDemo() {
  const KEY = 'jfexp-wiki-demo-v14';
  const now = () => new Date().toISOString().replace('T', ' ').slice(0, 19);
  let db;
  try { db = JSON.parse(localStorage.getItem(KEY) || 'null'); } catch { db = null; }
  if (!db) {
    const t = now();
    db = {
      spaces: structuredClone(SEED_SPACES),
      pages: SEED_PAGES.map((p) => ({ ...p, created_at: t, updated_at: t, updated_by: p.owner, marking: 'NP' })),
      versions: SEED_PAGES.map((p) => ({ slug: p.slug, version: 1, title: p.title, body: p.body, tags: p.tags, updated_at: t, updated_by: p.owner, note: 'Création' })),
      items: SEED_ITEMS.map((it) => ({ ...it, created_at: t, updated_at: t, updated_by: 'jfs@jfexp.fr', delivered_at: it.status === 'livre' ? t : null })),
      itemHistory: [],
    };
  }
  const persist = () => { try { localStorage.setItem(KEY, JSON.stringify(db)); } catch { /* stockage indisponible */ } };
  const user = { email: 'vous@jfexp.fr', role: 'member' };
  const strip = ({ body, ...rest }) => rest;
  const norm = (s) => s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
  const ok = (v) => Promise.resolve(structuredClone(v));
  const fail = (m, status = 404) => Promise.reject(Object.assign(new Error(m), { status }));
  const write = (slug, input, existing) => {
    if (!String(input.title || '').trim()) return fail('Titre obligatoire', 400);
    if (existing && input.base_version && +input.base_version !== existing.version) return fail('Conflit de version', 409);
    const t = now();
    const page = {
      ...(existing || { created_at: t, marking: 'NP' }),
      slug, title: input.title.trim(), body: input.body ?? '',
      tags: String(input.tags ?? '').split(',').map((x) => x.trim()).filter(Boolean).join(','),
      visibility: input.visibility || 'internal', space_id: input.space_id || existing?.space_id || 'general',
      owner: input.owner || existing?.owner || user.email,
      version: existing ? existing.version + 1 : 1, updated_at: t, updated_by: user.email,
    };
    db.pages = db.pages.filter((p) => p.slug !== slug).concat(page);
    db.versions.push({ slug, version: page.version, title: page.title, body: page.body, tags: page.tags, updated_at: t, updated_by: user.email, note: input.note || '' });
    persist();
    return ok(page);
  };
  return {
    demo: true,
    me: () => ok(user),
    facts: () => ok(db.pages.flatMap((p) => extractFacts(p.body).map((f) => ({ slug: p.slug, ...f })))),
    reindex: () => ok({ pages: db.pages.length }),
    fulltext: (slug, text) => { db.docText = db.docText || {}; db.docText[slug] = String(text).slice(0, 400000); persist(); return ok({ slug, chars: db.docText[slug].length }); },
    spaces: () => ok([...db.spaces].sort((a, b) => a.position - b.position)),
    createSpace: (s) => { const id = slugify(s.name); db.spaces.push({ id, name: s.name, description: s.description || '', icon: s.icon || '◆', position: 99 }); persist(); return ok({ id }); },
    pages: () => ok(db.pages.map(strip).sort((a, b) => a.title.localeCompare(b.title, 'fr'))),
    recent: () => ok([...db.pages].sort((a, b) => b.updated_at.localeCompare(a.updated_at)).slice(0, 12).map(strip)),
    page: (slug) => { const p = db.pages.find((x) => x.slug === slug); return p ? ok(p) : fail('Page introuvable'); },
    backlinks: (slug) => ok(db.pages.filter((p) => p.slug !== slug && p.body.includes(`[[${slug}]]`)).map(strip)),
    create: (input) => {
      let slug = slugify(input.title || '');
      if (!slug) return fail('Titre obligatoire', 400);
      if (db.pages.some((p) => p.slug === slug)) slug += '-' + Math.random().toString(36).slice(2, 6);
      return write(slug, input, null);
    },
    save: (slug, input) => write(slug, input, db.pages.find((p) => p.slug === slug)),
    remove: (slug) => { db.pages = db.pages.filter((p) => p.slug !== slug); persist(); return ok({ deleted: slug }); },
    versions: (slug) => ok(db.versions.filter((v) => v.slug === slug).sort((a, b) => b.version - a.version).map(({ body, ...r }) => r)),
    version: (slug, v) => { const x = db.versions.find((y) => y.slug === slug && y.version === +v); return x ? ok(x) : fail('Version introuvable'); },
    search: (q) => {
      const terms = norm(q).split(/\s+/).filter(Boolean);
      if (!terms.length) return ok([]);
      const hits = db.pages.map((p) => {
        const hay = norm(`${p.title} ${p.tags} ${p.body} ${(db.docText || {})[p.slug] || ''}`);
        if (!terms.every((t) => hay.includes(t))) return null;
        const full = `${p.body} ${(db.docText || {})[p.slug] || ''}`;
        const b = norm(full); const i = Math.max(0, b.indexOf(terms[0]) - 50);
        let excerpt = full.slice(i, i + 150).replace(/\s+/g, ' ');
        terms.forEach((t) => { excerpt = excerpt.replace(new RegExp(`(${t.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')})`, 'ig'), '⟦$1⟧'); });
        const score = terms.reduce((s, t) => s + (norm(p.title).includes(t) ? 10 : 0) + (norm(p.tags).includes(t) ? 5 : 0), 0);
        return { slug: p.slug, title: p.title, space_id: p.space_id, visibility: p.visibility, excerpt: (i ? '…' : '') + excerpt + '…', score };
      }).filter(Boolean).sort((a, b) => b.score - a.score);
      return ok(hits);
    },
    upload: (file) => new Promise((resolve, reject) => {
      if (file.size > 2 * 1024 * 1024) return reject(new Error('Mode démo : 2 Mo max'));
      const r = new FileReader(); r.onload = () => resolve({ url: r.result, name: file.name, type: file.type }); r.readAsDataURL(file);
    }),
    exportUrl: () => URL.createObjectURL(new Blob([JSON.stringify({ exported_at: new Date().toISOString(), spaces: db.spaces, pages: db.pages }, null, 2)], { type: 'application/json' })),

    items: () => ok([...db.items].sort((a, b) => a.id - b.id)),
    createItem: (it) => {
      if (!String(it.title || '').trim()) return fail('Intitulé obligatoire', 400);
      const t = now(); const id = Math.max(0, ...db.items.map((x) => x.id)) + 1;
      const row = { ...it, id, created_at: t, updated_at: t, updated_by: user.email, delivered_at: it.status === 'livre' ? t : null };
      db.items.push(row); persist(); return ok(row);
    },
    saveItem: (id, patch) => {
      const cur = db.items.find((x) => x.id === +id); if (!cur) return fail('Élément introuvable');
      const t = now(); const next = { ...cur, ...patch, id: cur.id, updated_at: t, updated_by: user.email };
      next.delivered_at = next.status === 'livre' ? (cur.delivered_at || t) : null;
      const F = ['title', 'details', 'domain', 'target', 'kind', 'decision', 'status', 'priority', 'requester', 'assignee', 'duplicate_of', 'source', 'page_slug', 'sensitive'];
      const changes = {}; for (const k of F) if (k in patch && String(cur[k] ?? '') !== String(next[k] ?? '')) changes[k] = [cur[k], next[k]];
      if (Object.keys(changes).length) db.itemHistory.push({ item_id: cur.id, at: t, by: user.email, changes: JSON.stringify(changes) });
      Object.assign(cur, next); persist(); return ok(cur);
    },
    deleteItem: (id) => { db.items = db.items.filter((x) => x.id !== +id); persist(); return ok({ deleted: +id }); },
    itemHistory: (id) => ok(db.itemHistory.filter((h) => h.item_id === +id).reverse()),
    importItems: (items, mode) => {
      if (mode === 'replace') db.items = [];
      const t = now(); let n = 0;
      for (const it of items) {
        if (!it.title) continue;
        const i = db.items.findIndex((x) => x.id === it.id);
        const row = { ...it, id: it.id ?? (Math.max(0, ...db.items.map((x) => x.id)) + 1), created_at: t, updated_at: t, updated_by: user.email, delivered_at: null };
        if (i >= 0) db.items[i] = { ...db.items[i], ...row }; else db.items.push(row);
        n++;
      }
      persist(); return ok({ imported: n });
    },
    reset: () => { try { localStorage.removeItem(KEY); } catch {} location.reload(); },
  };
}

let api = remote;
const state = { me: null, spaces: [], pages: [], facts: [], current: null, dirty: false };

// ─────────────────────────────────────────────────────────────
//  Utilitaires
// ─────────────────────────────────────────────────────────────
const $ = (s, el = document) => el.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
function slugify(s) { return s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '').slice(0, 80); }
const main = () => $('#main');
const spaceById = (id) => state.spaces.find((s) => s.id === id) || { id, name: id, icon: '◆' };
const VIS = { internal: 'Interne', partner: 'Partenaire', public: 'Public' };
const isMember = () => state.me?.role === 'member';

function ago(ts) {
  if (!ts) return '';
  const d = new Date(ts.replace(' ', 'T') + 'Z'); const s = (Date.now() - d) / 1000;
  if (s < 60) return 'à l\'instant';
  if (s < 3600) return `il y a ${Math.floor(s / 60)} min`;
  if (s < 86400) return `il y a ${Math.floor(s / 3600)} h`;
  if (s < 86400 * 7) return `il y a ${Math.floor(s / 86400)} j`;
  return d.toLocaleDateString('fr-FR', { day: 'numeric', month: 'short', year: 'numeric' });
}
const who = (email) => (email || '').split('@')[0];


// Boîte de confirmation intégrée (la confirmation native du navigateur est bloquée dans certains contextes)
function ask(message, okLabel = 'Confirmer') {
  return new Promise((resolve) => {
    const d = $('#dialog');
    d.innerHTML = `<h3>Confirmation</h3><p style="color:var(--muted)">${esc(message)}</p><div class="row"><button class="btn" id="ask-no">Annuler</button><button class="btn btn-primary" id="ask-yes">${esc(okLabel)}</button></div>`;
    const done = (v) => { d.close(); resolve(v); };
    $('#ask-no').onclick = () => done(false); $('#ask-yes').onclick = () => done(true);
    d.oncancel = () => resolve(false);
    d.showModal(); $('#ask-yes').focus();
  });
}

const suiviCtx = () => ({ api, $, esc, ask, toast, state, main, who, ago });
const libCtx = () => ({ api, $, esc, ask, toast, state, main, who, ago, refreshIndex, semIndex, isMember });

let toastTimer;
function toast(msg, error = false) {
  const t = $('#toast'); t.textContent = msg; t.className = 'toast' + (error ? ' error' : ''); t.hidden = false;
  clearTimeout(toastTimer); toastTimer = setTimeout(() => (t.hidden = true), 3200);
}

// ─────────────────────────────────────────────────────────────
//  Rendu Markdown : liens wiki [[slug]], encadrés > [!NOTE]
// ─────────────────────────────────────────────────────────────
const CALLOUTS = { NOTE: ['note', 'Note'], TIP: ['tip', 'Astuce'], WARNING: ['warning', 'Attention'], TODO: ['todo', 'À compléter'], IMPORTANT: ['warning', 'Important'] };
marked.use({ gfm: true, breaks: false });

// ── Organigramme : bloc ```organigramme (indentation = rattachement, « Nom | Rôle », ligne sans « | » = pôle)
const ORG_COLORS = ['#2474E8', '#3FB27F', '#E5A53A', '#A77BE0', '#3BB8C9', '#E5534B'];
function parseOrg(text) {
  const root = { children: [] }; const stack = [{ depth: -1, node: root }];
  for (const raw of text.split('\n')) {
    if (!raw.trim() || raw.trim().startsWith('//')) continue;
    const depth = raw.match(/^\s*/)[0].replace(/\t/g, '  ').length;
    const [name, role = '', note = ''] = raw.trim().split('|').map((x) => x.trim());
    const node = { name, role, note, group: !raw.includes('|'), children: [] };
    while (stack.length > 1 && stack[stack.length - 1].depth >= depth) stack.pop();
    stack[stack.length - 1].node.children.push(node);
    stack.push({ depth, node });
  }
  return root.children;
}
const countPeople = (n) => (n.group ? 0 : 1) + n.children.reduce((s, c) => s + countPeople(c), 0);
function orgCard(n) {
  const m = n.name.match(/^(.*?)\s*[«"“](.+?)[»"”]\s*$/);
  const first = m ? m[1] : n.name, nick = m ? m[2] : '';
  const initials = first.split(/[\s-]+/).filter(Boolean).slice(0, 2).map((w) => w[0]).join('').toUpperCase();
  return `<div class="org-card" tabindex="0"><span class="org-av">${esc(initials)}</span><span class="org-id"><strong>${esc(first)}</strong>${nick ? ` <em>« ${esc(nick)} »</em>` : ''}<small>${esc(n.role)}${n.note ? ` · ${esc(n.note)}` : ''}</small></span></div>`;
}
function orgBranch(n) {
  if (n.group) return `<div class="org-group"><button class="org-gl" type="button">${esc(n.name)} <span>${countPeople(n)}</span></button><div class="org-sub">${n.children.map(orgBranch).join('')}</div></div>`;
  return `<div class="org-person">${orgCard(n)}${n.children.length ? `<div class="org-sub">${n.children.map(orgBranch).join('')}</div>` : ''}</div>`;
}
function renderOrg(text) {
  const tops = parseOrg(text);
  return tops.map((top) => {
    const branches = top.children;
    return `<div class="org">
      <div class="org-filter">${branches.map((b, i) => `<button type="button" data-org-f="${i}" style="--c:${ORG_COLORS[i % ORG_COLORS.length]}">${esc(b.group ? b.name : b.role || b.name)}</button>`).join('')}</div>
      <div class="org-top">${orgCard(top)}</div>
      <div class="org-cols">${branches.map((b, i) => `<div class="org-col" data-org-i="${i}" style="--c:${ORG_COLORS[i % ORG_COLORS.length]}">${orgBranch(b)}</div>`).join('')}</div>
      <div class="org-total">${countPeople(top)} personnes</div>
    </div>`;
  }).join('');
}
marked.use({ renderer: { code(token) { return token.lang === 'organigramme' ? renderOrg(token.text) : false; } } });

// Interactions (filtre par pôle, repli des groupes)
document.addEventListener('click', (e) => {
  const f = e.target.closest('[data-org-f]');
  if (f) {
    const org = f.closest('.org'); const on = !f.classList.contains('on');
    org.querySelectorAll('[data-org-f]').forEach((b) => b.classList.toggle('on', on && b === f));
    org.classList.toggle('filtered', on);
    org.querySelectorAll('.org-col').forEach((c) => c.classList.toggle('hit', on && c.dataset.orgI === f.dataset.orgF));
  }
  const g = e.target.closest('.org-gl');
  if (g) g.parentElement.classList.toggle('closed');
});


// Liens wiki [[slug]] / [[slug|libellé]] — extension marked (ignorée dans le code)
marked.use({ extensions: [{
  name: 'wikilink', level: 'inline',
  start: (src) => src.indexOf('[['),
  tokenizer(src) {
    const m = /^\[\[([a-z0-9-]+)(?:\|([^\]]+))?\]\]/.exec(src);
    if (m) return { type: 'wikilink', raw: m[0], slug: m[1], label: m[2] };
  },
  renderer(t) {
    const p = state.pages.find((x) => x.slug === t.slug);
    return p ? `<a href="#/p/${t.slug}">${esc(t.label || p.title)}</a>`
      : `<a class="wl-missing" href="#/new?slug=${t.slug}" title="Page à créer">${esc(t.label || t.slug)}</a>`;
  },
}] });


// ─────────────────────────────────────────────────────────────
//  Couche sémantique (à la Semantic MediaWiki)
// ─────────────────────────────────────────────────────────────
const enc = encodeURIComponent;
const builtins = (p) => ({ Espace: spaceById(p.space_id).name, Responsable: who(p.owner), Tag: (p.tags || '').split(',').map((t) => t.trim()).filter(Boolean), Visibilité: VIS[p.visibility] });
const semIndex = () => buildIndex(state.pages, state.facts, builtins);
function pageFor(value) {
  const n = snorm(value);
  return state.pages.find((p) => snorm(p.title) === n || p.slug === slugify(value));
}
function valueHtml(prop, v) {
  if (snorm(prop) === snorm(CAT_PROP)) return `<a href="#/categorie/${enc(v)}">${esc(v)}</a>`;
  if (snorm(prop) === 'fichier') return `<a class="btn btn-ghost bib-file" href="${esc(v)}" download>⬇ Télécharger</a>`;
  if (snorm(prop) === 'espace') { const sp = state.spaces.find((x) => snorm(x.name) === snorm(v)); if (sp) return `<a href="#/s/${sp.id}">${esc(v)}</a>`; }
  const pg = pageFor(v);
  if (pg) return `<a href="#/p/${pg.slug}">${esc(v)}</a>`;
  if (/^https?:\/\//.test(v)) return `<a href="${esc(v)}" target="_blank" rel="noopener">${esc(v)}</a>`;
  return `<a class="smw-v" href="#/propriete/${enc(prop)}?v=${enc(v)}" title="Autres pages où ${esc(prop)} = ${esc(v)}">${esc(v)}</a>`;
}
function renderAsk(text) {
  let q;
  try { q = parseAsk(text); } catch { return '<div class="ask-err">Requête illisible</div>'; }
  const { rows, total } = runAsk(q, semIndex());
  const cell = (e, po) => (e.props.get(snorm(po.prop))?.values || []).map((v) => valueHtml(po.prop, v)).join(', ');
  const title = (e) => `<a href="#/p/${e.slug}">${esc(e.title)}</a>`;
  const more = total > rows.length ? `<div class="ask-more">… et ${total - rows.length} autre${total - rows.length > 1 ? 's' : ''}</div>` : '';
  if (q.format === 'count') return `<span class="ask-count">${total}</span>`;
  if (!rows.length) return '<div class="ask-empty">Aucune page ne correspond à cette requête.</div>';
  if (q.format === 'ul' || q.format === 'ol') {
    const tag = q.format;
    return `<${tag} class="ask-list">${rows.map((e) => `<li>${title(e)}${q.printouts.length ? ` <span class="ask-po">${q.printouts.map((po) => { const c = cell(e, po); return c ? `${esc(po.label)} : ${c}` : ''; }).filter(Boolean).join(' · ')}</span>` : ''}</li>`).join('')}</${tag}>${more}`;
  }
  if (q.format === 'list') return `<p class="ask-inline">${rows.map(title).join(', ')}</p>${more}`;
  const showMain = q.mainlabel !== '-';
  return `<div class="scroll"><table class="ask"><thead><tr>${showMain ? `<th>${esc(q.mainlabel)}</th>` : ''}${q.printouts.map((po) => `<th>${esc(po.label)}</th>`).join('')}</tr></thead>
    <tbody>${rows.map((e) => `<tr>${showMain ? `<td>${title(e)}</td>` : ''}${q.printouts.map((po) => `<td>${cell(e, po)}</td>`).join('')}</tr>`).join('')}</tbody></table></div>${more}`;
}
marked.use({ extensions: [
  { name: 'smwcat', level: 'inline', start: (src) => src.search(/\[\[\s*(?:Catégorie|Categorie|Category)\s*:/i),
    tokenizer(src) { const m = /^\[\[\s*(?:Catégorie|Categorie|Category)\s*:\s*([^\]|]+?)\s*\]\]/i.exec(src); if (m) return { type: 'smwcat', raw: m[0], name: m[1] }; },
    renderer() { return ''; } },
  { name: 'smwprop', level: 'inline', start: (src) => src.search(/\[\[[^[\]:|]+?::/),
    tokenizer(src) { const m = /^\[\[\s*([^[\]:|]+?)\s*::\s*([^\]|]+?)\s*(?:\|([^\]]*))?\]\]/.exec(src); if (m) return { type: 'smwprop', raw: m[0], prop: propName(m[1]), value: m[2], label: m[3] }; },
    renderer(t) {
      const vals = splitValues(t.value);
      if (t.label !== undefined) return `<span class="smw-a" title="${esc(t.prop)} : ${esc(t.value)}">${esc(t.label)}</span>`;
      return vals.map((v) => valueHtml(t.prop, v)).join(', ');
    } },
  { name: 'smwask', level: 'block', start: (src) => src.search(/\{\{\s*#ask\s*:/i),
    tokenizer(src) { const m = /^\{\{\s*#ask\s*:([\s\S]*?)\}\}[ \t]*(?:\n+|$)/i.exec(src); if (m) return { type: 'smwask', raw: m[0], text: m[1] }; },
    renderer(t) { return `<div class="ask-box">${renderAsk(t.text)}</div>`; } },
] });

function factboxHtml(slug) {
  const mine = state.facts.filter((f) => f.slug === slug);
  if (!mine.length) return '';
  const cats = mine.filter((f) => f.prop === CAT_PROP);
  const props = new Map();
  for (const f of mine) if (f.prop !== CAT_PROP) { if (!props.has(f.prop)) props.set(f.prop, []); props.get(f.prop).push(f.value); }
  return `<aside class="factbox">
    ${props.size ? `<h4>Faits sur cette page <a href="#/requete">Requête</a></h4><table>${[...props].map(([p, vs]) => `<tr><th><a href="#/propriete/${enc(p)}">${esc(p)}</a></th><td>${vs.map((v) => valueHtml(p, v)).join(', ')}</td></tr>`).join('')}</table>` : ''}
    ${cats.length ? `<div class="catlinks">Catégories : ${cats.map((c) => `<a href="#/categorie/${enc(c.value)}">${esc(c.value)}</a>`).join(' · ')}</div>` : ''}
  </aside>`;
}

// ── Pages spéciales ──
function viewCategory(name) {
  state.current = null; renderSidebar();
  const idx = semIndex();
  const members = [...idx.values()].filter((e) => (e.props.get(snorm(CAT_PROP))?.values || []).some((v) => snorm(v) === snorm(name))).sort((a, b) => a.title.localeCompare(b.title, 'fr'));
  const freq = new Map();
  for (const e of members) for (const [k, v] of e.props) if (!['categorie', 'espace', 'responsable', 'tag', 'visibilite'].includes(k)) freq.set(v.name, (freq.get(v.name) || 0) + 1);
  const cols = [...freq].sort((a, b) => b[1] - a[1]).slice(0, 6).map(([n]) => n);
  const q = `[[Catégorie:${name}]] ${cols.map((c) => `|?${c}`).join(' ')} |?Espace |?Responsable`;
  main().innerHTML = `
    <div class="crumbs"><a href="#/">Accueil</a> / <a href="#/categories">Catégories</a></div>
    <h1 class="page-title">Catégorie : ${esc(name)}</h1>
    <p class="sp-lead">${members.length} page${members.length > 1 ? 's' : ''} dans cette catégorie. Pour y ajouter une page, écrivez <code>[[Catégorie:${esc(name)}]]</code> dans son texte.</p>
    <div class="md">${members.length ? renderAsk(q) : '<div class="ask-empty">Aucune page.</div>'}</div>`;
}

function viewCategories() {
  state.current = null; renderSidebar();
  const counts = new Map();
  for (const f of state.facts) if (f.prop === CAT_PROP) counts.set(f.value, (counts.get(f.value) || 0) + 1);
  main().innerHTML = `<div class="crumbs"><a href="#/">Accueil</a></div><h1 class="page-title">Catégories</h1>
    <div class="list">${[...counts].sort((a, b) => a[0].localeCompare(b[0], 'fr')).map(([c, n]) => `<a href="#/categorie/${enc(c)}"><span>${esc(c)}</span><span class="when">${n} page${n > 1 ? 's' : ''}</span></a>`).join('') || '<div class="empty">Aucune catégorie. Ajoutez <code>[[Catégorie:Nom]]</code> dans une page.</div>'}</div>`;
}

function viewProperties() {
  state.current = null; renderSidebar();
  const m = new Map();
  for (const f of state.facts) if (f.prop !== CAT_PROP) { if (!m.has(f.prop)) m.set(f.prop, { pages: new Set(), values: new Set() }); m.get(f.prop).pages.add(f.slug); m.get(f.prop).values.add(f.value); }
  main().innerHTML = `<div class="crumbs"><a href="#/">Accueil</a></div><h1 class="page-title">Propriétés</h1>
    <p class="sp-lead">Chaque propriété est créée en l'utilisant dans une page : <code>[[Nom de la propriété::valeur]]</code>. Propriétés automatiques : Espace, Responsable, Tag, Visibilité.</p>
    <div class="scroll"><table class="ask"><thead><tr><th>Propriété</th><th>Pages</th><th>Valeurs (exemples)</th></tr></thead><tbody>
    ${[...m].sort((a, b) => a[0].localeCompare(b[0], 'fr')).map(([p, d]) => `<tr><td><a href="#/propriete/${enc(p)}">${esc(p)}</a></td><td>${d.pages.size}</td><td>${[...d.values].slice(0, 5).map((v) => valueHtml(p, v)).join(', ')}${d.values.size > 5 ? ' …' : ''}</td></tr>`).join('') || '<tr><td colspan="3">Aucune propriété pour le moment.</td></tr>'}
    </tbody></table></div>`;
}

function viewProperty(name, value) {
  state.current = null; renderSidebar();
  const idx = semIndex(); const k = snorm(name);
  const rows = [...idx.values()].filter((e) => { const vs = e.props.get(k)?.values || []; return value ? vs.some((v) => snorm(v) === snorm(value)) : vs.length; });
  const values = new Map();
  for (const e of idx.values()) for (const v of e.props.get(k)?.values || []) values.set(v, (values.get(v) || 0) + 1);
  main().innerHTML = `<div class="crumbs"><a href="#/">Accueil</a> / <a href="#/proprietes">Propriétés</a></div>
    <h1 class="page-title">${esc(name)}${value ? ` = ${esc(value)}` : ''}</h1>
    <div class="sp-values">${[...values].sort((a, b) => b[1] - a[1]).map(([v, n]) => `<a class="tag ${value && snorm(v) === snorm(value) ? 'on' : ''}" href="#/propriete/${enc(name)}${snorm(v) === snorm(value) ? '' : `?v=${enc(v)}`}">${esc(v)} <b>${n}</b></a>`).join(' ')}</div>
    <div class="list">${rows.sort((a, b) => a.title.localeCompare(b.title, 'fr')).map((e) => `<a href="#/p/${e.slug}"><span>${esc(e.title)}</span><span class="when">${(e.props.get(k)?.values || []).map(esc).join(', ')}</span></a>`).join('') || '<div class="empty">Aucune page.</div>'}</div>`;
}

const ASK_EXAMPLE = '[[Catégorie:Brique ODIAN]]\n|?Nature\n|?Rôle\n|?Dépôt\n|sort=Nature';
function viewAskPage(params) {
  state.current = null; renderSidebar();
  const init = params.get('q') || ASK_EXAMPLE;
  main().innerHTML = `<div class="crumbs"><a href="#/">Accueil</a></div><h1 class="page-title">Requête sémantique</h1>
    <p class="sp-lead">Interrogez le wiki comme une base de données. Le résultat se met à jour pendant la saisie. Pour l'intégrer à une page : <code>{{#ask: … }}</code>.</p>
    <div class="ask-editor"><textarea id="ask-q" spellcheck="false" rows="7">${esc(init)}</textarea>
      <div class="ask-help"><b>Conditions</b> <code>[[Catégorie:X]]</code> <code>[[Propriété::valeur]]</code> <code>[[P::A||B]]</code> <code>[[P::!X]]</code> <code>[[P::~*mot*]]</code> <code>[[P::+]]</code> <code>[[P::&gt;3]]</code><br>
      <b>Colonnes</b> <code>|?Propriété</code> <code>|?Propriété=Libellé</code> · <b>Options</b> <code>|format=table|ul|ol|list|count</code> <code>|sort=P</code> <code>|order=desc</code> <code>|limit=20</code> <code>|mainlabel=-</code></div>
      <button class="btn" id="ask-copy">Copier pour une page</button></div>
    <div class="md" id="ask-out"></div>`;
  const ta = $('#ask-q'), out = $('#ask-out');
  const run = () => { out.innerHTML = renderAsk(ta.value); enhance(out); };
  ta.oninput = run; run();
  $('#ask-copy').onclick = async () => {
    try { await navigator.clipboard.writeText(`{{#ask: ${ta.value.trim()}\n}}`); toast('Requête copiée'); } catch { toast('Copie impossible : sélectionnez le texte à la main', true); }
  };
}

function renderMarkdown(src) {
  let html = DOMPurify.sanitize(marked.parse(String(src || '')));
  html = html.replace(/<blockquote>\s*<p>\[!(\w+)\]\s*(?:<br>)?\s*/g, (m, kind) => {
    const c = CALLOUTS[kind.toUpperCase()]; if (!c) return m;
    return `<blockquote class="callout ${c[0]}"><div class="callout-title">${c[1]}</div><p>`;
  });
  return html;
}

function addHeadingIds(container) {
  const seen = {};
  return [...container.querySelectorAll('h2, h3')].map((h) => {
    let id = slugify(h.textContent) || 'section'; seen[id] = (seen[id] || 0) + 1; if (seen[id] > 1) id += '-' + seen[id];
    h.id = id; return { id, text: h.textContent, level: h.tagName === 'H3' ? 3 : 2 };
  });
}


// ── Sigles : définitions lues dans la page [[glossaire]], affichées au survol partout dans le wiki
let ACRO = new Map(), ACRO_RE = null;
async function loadGlossary() {
  ACRO = new Map();
  try {
    const g = await api.page('glossaire');
    for (const line of g.body.split('\n')) {
      const m = line.match(/^\|\s*\*{0,2}([^|*]+?)\*{0,2}\s*\|\s*([^|]+?)\s*\|\s*$/);
      if (!m || /^-+$/.test(m[1]) || m[1] === 'Terme') continue;
      m[1].split('/').map((t) => t.trim()).filter((t) => /^(?=.*[A-Z])[A-Z0-9][A-Za-z0-9-]*$/.test(t)).forEach((t) => ACRO.set(t, m[2]));
    }
  } catch { /* pas de glossaire */ }
  const keys = [...ACRO.keys()].sort((a, b) => b.length - a.length).map((k) => k.replace(/[-]/g, '\\-'));
  ACRO_RE = keys.length ? new RegExp(`(?<![\\w-])(${keys.join('|')})(?![\\w-])`, 'g') : null;
}
function enhance(root) {
  if (!ACRO_RE || !root) return;
  const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, {
    acceptNode: (n) => n.parentElement.closest('code, pre, a, abbr, h1, h2, h3, .org-gl, .org-filter') ? NodeFilter.FILTER_REJECT : NodeFilter.FILTER_ACCEPT,
  });
  const nodes = []; while (walker.nextNode()) nodes.push(walker.currentNode);
  for (const n of nodes) {
    ACRO_RE.lastIndex = 0;
    if (!ACRO_RE.test(n.data)) continue;
    const frag = document.createDocumentFragment(); let last = 0;
    n.data.replace(ACRO_RE, (m, _t, i) => {
      frag.append(n.data.slice(last, i));
      const a = document.createElement('abbr'); a.className = 'acr'; a.textContent = m; a.tabIndex = 0;
      a.dataset.def = ACRO.get(m); a.setAttribute('aria-label', `${m} : ${ACRO.get(m)}`);
      frag.append(a); last = i + m.length; return m;
    });
    frag.append(n.data.slice(last)); n.replaceWith(frag);
  }
}

// ─────────────────────────────────────────────────────────────
//  Barre latérale
// ─────────────────────────────────────────────────────────────
const collapsed = new Set(['bibliotheque']);
function renderSidebar() {
  const cur = state.current;
  const suiviLink = isMember() && !READER ? `<a class="side-suivi ${location.hash.startsWith('#/suivi') ? 'current' : ''}" href="#/suivi"><span class="ic">▤</span>Suivi des développements</a>` : '';
  const libLink = READER ? '' : `<a class="side-suivi ${location.hash.startsWith('#/bibliotheque') ? 'current' : ''}" href="#/bibliotheque"><span class="ic">▥</span>Bibliothèque</a>`;
  const tools = READER ? '' : `<div class="side-tools"><a href="#/categories">Catégories</a><a href="#/proprietes">Propriétés</a><a href="#/requete">Requête</a></div>`;
  $('#sidebar').innerHTML = suiviLink + libLink + tools + state.spaces.map((s) => {
    const pages = state.pages.filter((p) => p.space_id === s.id);
    if (READER && !pages.length) return '';
    return `<div class="space ${collapsed.has(s.id) ? 'collapsed' : ''}" data-space="${esc(s.id)}">
      <button class="space-head"><span class="ic">${esc(s.icon)}</span>${esc(s.name)}<span class="n">${pages.length}</span></button>
      <ul class="space-pages">${pages.map((p) => `<li><a href="#/p/${p.slug}" class="${p.slug === cur ? 'current' : ''}">${esc(p.title)}${p.visibility !== 'internal' ? `<span class="vis">${VIS[p.visibility].toLowerCase()}</span>` : ''}</a></li>`).join('')
        || '<li><a href="#/s/' + esc(s.id) + '" style="color:var(--gray)">Aucune page</a></li>'}</ul>
    </div>`;
  }).join('');
}
$('#sidebar').addEventListener('click', (e) => {
  const head = e.target.closest('.space-head');
  if (head) { const id = head.parentElement.dataset.space; collapsed.has(id) ? collapsed.delete(id) : collapsed.add(id); head.parentElement.classList.toggle('collapsed'); }
  if (e.target.closest('a')) $('#sidebar').classList.remove('open');
});

async function refreshIndex() {
  [state.spaces, state.pages, , state.facts] = await Promise.all([api.spaces(), api.pages(), loadGlossary(), api.facts().catch(() => [])]);
  renderSidebar();
}

// ─────────────────────────────────────────────────────────────
//  Vues
// ─────────────────────────────────────────────────────────────
async function viewHome() {
  state.current = null; renderSidebar();
  const recent = await api.recent();
  main().innerHTML = `
    <div class="hero">
      <h1>${READER ? 'Documentation ODIAN' : 'Le savoir des équipes, au même endroit.'}</h1>
      <p>${READER ? 'Make complexity visible.' : `${state.pages.length} pages · ${state.spaces.length} espaces · Béthune & Amsterdam`}</p>
    </div>
    <div class="grid">${state.spaces.map((s) => {
      const n = state.pages.filter((p) => p.space_id === s.id).length;
      if (READER && !n) return '';
      return `<a class="card" href="#/s/${esc(s.id)}"><span class="ic">${esc(s.icon)}</span><h3>${esc(s.name)}</h3><p>${esc(s.description)}</p><div class="meta">${n} page${n > 1 ? 's' : ''}</div></a>`;
    }).join('')}</div>
    <div id="home-suivi"></div>
    <div class="section-title">Pages modifiées récemment</div>
    <div class="list">${recent.map((p) => `<a href="#/p/${p.slug}"><span>${esc(p.title)}</span><span class="sp">${esc(spaceById(p.space_id).name)}</span><span class="when">${who(p.updated_by)} · ${ago(p.updated_at)}</span></a>`).join('') || '<div class="empty">Aucune page pour le moment.</div>'}</div>`;
  if (isMember() && !READER) recentDelivered(suiviCtx()).then((h) => { const el = $('#home-suivi'); if (el) el.innerHTML = h; });
}

async function viewSpace(id) {
  state.current = null; renderSidebar();
  const s = spaceById(id); const pages = state.pages.filter((p) => p.space_id === id);
  main().innerHTML = `
    <div class="crumbs"><a href="#/">Accueil</a></div>
    <div class="page-meta" style="border:0;padding:0;margin-bottom:20px">
      <h1 class="page-title" style="margin:0"><span style="color:var(--accent)">${esc(s.icon)}</span> ${esc(s.name)}</h1>
      <div class="actions"><a class="btn btn-primary member-only" href="#/new?space=${esc(id)}" style="display:inline-flex;align-items:center;text-decoration:none">+ Page dans cet espace</a></div>
    </div>
    <p style="color:var(--dim);margin-top:-10px">${esc(s.description)}</p>
    <div class="list">${pages.map((p) => `<a href="#/p/${p.slug}"><span>${esc(p.title)}</span>${p.tags ? `<span class="sp">${p.tags.split(',').map((t) => `<span class="tag">${esc(t)}</span>`).join(' ')}</span>` : ''}<span class="when">${who(p.updated_by)} · ${ago(p.updated_at)}</span></a>`).join('') || '<div class="empty">Cet espace est vide. Lancez la première page.</div>'}</div>`;
}

async function viewPage(slug) {
  state.current = slug; renderSidebar();
  let page;
  try { page = await api.page(slug); } catch (e) {
    main().innerHTML = `<div class="empty"><p>Cette page n'existe pas (encore).</p>${isMember() ? `<a class="btn btn-primary" style="display:inline-flex;align-items:center" href="#/new?slug=${esc(slug)}">Créer « ${esc(slug)} »</a>` : ''}</div>`;
    return;
  }
  const s = spaceById(page.space_id);
  main().innerHTML = `
    <div class="page-wrap">
      <article class="page-body">
        <div class="marking"><span>${esc(page.marking || 'NP')} · NON PROTÉGÉ</span><span class="vis-${page.visibility}">${VIS[page.visibility].toUpperCase()}</span></div>
        <div class="crumbs"><a href="#/">Accueil</a> / <a href="#/s/${esc(s.id)}">${esc(s.name)}</a></div>
        <h1 class="page-title">${esc(page.title)}</h1>
        <div class="page-meta">
          <span>Responsable : <strong>${esc(who(page.owner))}</strong></span>
          <span>Modifié ${ago(page.updated_at)} par ${esc(who(page.updated_by))}</span>
          <span style="font-family:var(--f-mono);font-size:12px">v${page.version}</span>
          ${page.tags ? page.tags.split(',').map((t) => `<a class="tag" href="#/search?q=${encodeURIComponent(t)}">${esc(t)}</a>`).join(' ') : ''}
          <span class="actions member-only">
            <a class="btn btn-ghost" style="display:inline-flex;align-items:center;text-decoration:none" href="#/p/${slug}/history">Historique</a>
            <a class="btn btn-primary" style="display:inline-flex;align-items:center;text-decoration:none" href="#/p/${slug}/edit">Modifier  <span style="opacity:.6;font-size:11px;margin-left:6px">E</span></a>
          </span>
        </div>
        <div class="md" id="md">${renderMarkdown(page.body)}</div>
        ${(() => { const f = (k) => state.facts.find((x) => x.slug === slug && snorm(x.prop) === k)?.value; return previewHtml(f('fichier'), f('format') || '', esc); })()}
        <div id="factbox">${factboxHtml(slug)}</div>
        <div id="linked-items"></div>
        <div class="backlinks" id="backlinks" hidden></div>
      </article>
      <aside class="toc" id="toc"></aside>
    </div>`;
  if (slug !== 'glossaire') enhance($('#md'));
  if ($('#md .org')) { $('.page-wrap').classList.add('wide'); $('#toc').remove(); }
  let heads = addHeadingIds($('#md'));
  if (heads.length > 14) heads = heads.filter((h) => h.level === 2);
  if (heads.length > 1 && $('#toc')) $('#toc').innerHTML = `<h4>Sur cette page</h4>${heads.map((h) => `<a class="l${h.level}" href="#/p/${slug}" data-anchor="${h.id}">${esc(h.text)}</a>`).join('')}`;
  if ($('#toc')) $('#toc').onclick = (e) => { const a = e.target.closest('[data-anchor]'); if (a) { e.preventDefault(); document.getElementById(a.dataset.anchor)?.scrollIntoView({ behavior: 'smooth' }); } };
  if (isMember() && !READER) linkedItems(suiviCtx(), slug).then((h) => { const el = $('#linked-items'); if (el) el.innerHTML = h; });
  api.backlinks(slug).then((bl) => {
    if (!bl.length) return;
    const el = $('#backlinks'); el.hidden = false;
    el.innerHTML = `<h4>Pages qui renvoient ici</h4>${bl.map((b) => `<a href="#/p/${b.slug}">← ${esc(b.title)}</a>`).join('')}`;
  }).catch(() => {});
}

// ── Modèles de page ──
const TEMPLATES = [
  { id: 'blank', ic: '□', name: 'Page vierge', desc: 'Partir de zéro', body: '' },
  { id: 'procedure', ic: '▸', name: 'Procédure', desc: 'Étapes à suivre pour une tâche récurrente', tags: 'procédure', body: `## Objectif\n\nCe que cette procédure permet de faire, en une phrase.\n\n## Prérequis\n\n- …\n\n## Étapes\n\n1. …\n2. …\n3. …\n\n## Vérifier que ça a marché\n\n- …\n\n## En cas de problème\n\n> [!TIP]\n> Symptôme → cause probable → solution.\n` },
  { id: 'outil', ic: '◉', name: 'Fiche outil / brique', desc: 'Présenter un outil ou une brique ODIAN', tags: 'outil', body: `> [[Rôle::…]] : en une phrase, à quoi sert cet outil.\n\n| Propriété | Valeur |\n|---|---|\n| Nature | [[Nature::Démonstrateur]] |\n| Dépôt | [[Dépôt::JFEXP/…]] |\n\n## À quoi ça sert\n\n…\n\n## Prise en main\n\n\`\`\`bash\n# lancer en local\n\`\`\`\n\n## Entrées / sorties\n\n| Entrée | Sortie |\n|---|---|\n| … | … |\n\n## Liens\n\n- Pages liées : [[odian-panorama]]\n\n[[Catégorie:Brique ODIAN]]\n` },
  { id: 'retex', ic: '◎', name: 'RETEX', desc: 'Retour d\'expérience après exercice ou déploiement', tags: 'retex', body: SEED_PAGES.find((p) => p.slug === 'modele-retex').body },
  { id: 'adr', ic: '⌘', name: 'Décision technique', desc: 'Tracer un choix d\'architecture et ses raisons', tags: 'décision', body: `- **Statut :** proposée · acceptée · remplacée\n- **Date :** ${new Date().toLocaleDateString('fr-FR')}\n\n## Contexte\n\nQuel problème, quelles contraintes ?\n\n## Options envisagées\n\n1. **Option A** — avantages / inconvénients\n2. **Option B** — avantages / inconvénients\n\n## Décision\n\n…\n\n## Conséquences\n\n…\n` },
  { id: 'reunion', ic: '≡', name: 'Compte rendu', desc: 'Réunion, point d\'équipe, atelier', tags: 'compte-rendu', body: `- **Date :** ${new Date().toLocaleDateString('fr-FR')}\n- **Présents :** …\n\n## Points abordés\n\n- …\n\n## Décisions\n\n- …\n\n## Actions\n\n- [ ] … — responsable, échéance\n` },
];

function viewNew(params) {
  state.current = null; renderSidebar();
  if (!isMember()) return viewHome();
  main().innerHTML = `
    <div class="crumbs"><a href="#/">Accueil</a></div>
    <h1 class="page-title">Nouvelle page</h1>
    <p style="color:var(--dim);margin:0 0 20px">Choisissez un point de départ.</p>
    <div class="templates">${TEMPLATES.map((t) => `<button data-t="${t.id}"><span class="ic">${t.ic}</span><h3>${t.name}</h3><p>${t.desc}</p></button>`).join('')}</div>`;
  main().querySelector('.templates').onclick = (e) => {
    const b = e.target.closest('[data-t]'); if (!b) return;
    const t = TEMPLATES.find((x) => x.id === b.dataset.t);
    const title = params.get('slug') ? params.get('slug').replace(/-/g, ' ').replace(/^./, (c) => c.toUpperCase()) : '';
    viewEditor(null, { title, body: t.body, tags: t.tags || '', space_id: params.get('space') || 'general', visibility: 'internal', owner: state.me.email, _slug: params.get('slug') });
  };
}

async function viewEditor(slug, draft) {
  state.current = slug; renderSidebar();
  const page = slug ? await api.page(slug) : draft;
  const visOpts = Object.entries(VIS).map(([k, v]) => `<option value="${k}" ${page.visibility === k ? 'selected' : ''}>${v}</option>`).join('');
  const spaceOpts = state.spaces.map((s) => `<option value="${esc(s.id)}" ${page.space_id === s.id ? 'selected' : ''}>${esc(s.name)}</option>`).join('');
  main().innerHTML = `
    <div class="editor">
      <div class="editor-head"><input class="editor-title" id="title-input" placeholder="Titre de la page" value="${esc(page.title)}"></div>
      <div class="editor-fields">
        <label class="field">Espace<select id="f-space">${spaceOpts}</select></label>
        <label class="field">Visibilité<select id="f-vis">${visOpts}</select></label>
        <label class="field" style="flex:1;min-width:180px">Tags (virgules)<input id="f-tags" value="${esc(page.tags)}"></label>
        <label class="field">Responsable<input id="f-owner" value="${esc(page.owner)}"></label>
      </div>
      <div class="editor-panes" id="panes">
        <div class="editor-toolbar">
          <button data-md="h2" title="Titre">H2</button><button data-md="b" title="Gras">B</button><button data-md="i" title="Italique"><i>I</i></button>
          <span class="sep"></span>
          <button data-md="ul" title="Liste">• liste</button><button data-md="task" title="Case à cocher">☐ tâche</button><button data-md="table" title="Tableau">tableau</button><button data-md="code" title="Code">{ }</button>
          <span class="sep"></span>
          <button data-md="link" title="Lien vers une page du wiki">[[lien]]</button><button data-md="note" title="Encadré">encadré</button><span class="sep"></span><button data-md="prop" title="Annotation sémantique">propriété</button><button data-md="cat" title="Catégorie">catégorie</button><button data-md="ask" title="Requête sémantique">requête</button><span class="sep"></span><button data-md="img" title="Image / fichier">image</button>
          <button class="right" data-md="toggle" title="Afficher / masquer l'aperçu">aperçu ◫</button>
        </div>
        <textarea id="body-input" spellcheck="true" placeholder="Écrivez en Markdown… Glissez-déposez une image ici.">${esc(page.body)}</textarea>
        <div class="preview md" id="preview"></div>
      </div>
      <div class="editor-foot">
        <input class="note" id="f-note" placeholder="Note de version (facultatif) — ex. « ajout de la section déploiement »">
        <span class="hint">Ctrl+S</span>
        ${slug ? `<button class="btn btn-ghost btn-danger" id="del-btn">Supprimer</button>` : ''}
        <a class="btn btn-ghost" style="display:inline-flex;align-items:center;text-decoration:none" href="${slug ? `#/p/${slug}` : '#/'}" id="cancel-btn">Annuler</a>
        <button class="btn btn-primary" id="save-btn">Enregistrer</button>
      </div>
      <input type="file" id="file-input" hidden>
    </div>`;

  const ta = $('#body-input'); const pv = $('#preview');
  const update = () => { pv.innerHTML = renderMarkdown(ta.value); enhance(pv); state.dirty = true; };
  pv.innerHTML = renderMarkdown(ta.value); enhance(pv); state.dirty = false;
  ta.addEventListener('input', update);
  main().querySelectorAll('.editor-fields input, .editor-fields select, #title-input').forEach((el) => el.addEventListener('input', () => (state.dirty = true)));
  ta.focus(); if (!slug) $('#title-input').focus();

  const wrap = (before, after = '', placeholder = '') => {
    const { selectionStart: s, selectionEnd: e, value } = ta;
    const sel = value.slice(s, e) || placeholder;
    ta.setRangeText(before + sel + after, s, e, 'end');
    if (!value.slice(s, e) && placeholder) { ta.selectionStart = s + before.length; ta.selectionEnd = s + before.length + placeholder.length; }
    ta.focus(); update();
  };
  const line = (txt) => { const s = ta.selectionStart; const atStart = s === 0 || ta.value[s - 1] === '\n'; wrap((atStart ? '' : '\n') + txt); };
  const ACTIONS = {
    h2: () => line('## ', ''), b: () => wrap('**', '**', 'texte'), i: () => wrap('*', '*', 'texte'),
    ul: () => line('- '), task: () => line('- [ ] '), code: () => wrap('\n```\n', '\n```\n', 'code'),
    table: () => line('| Colonne | Colonne |\n|---|---|\n| … | … |\n'),
    note: () => line('> [!NOTE]\n> '),
    prop: () => wrap('[[Propriété::', ']]', 'valeur'),
    cat: () => wrap('[[Catégorie:', ']]', 'Nom'),
    ask: () => line('{{#ask: [[Catégorie:Brique ODIAN]]\n|?Nature\n|?Rôle\n|format=table\n}}\n'),
    link: () => pickPage((slug) => wrap(`[[${slug}]]`)),
    img: () => $('#file-input').click(),
    toggle: () => $('#panes').classList.toggle('no-preview'),
  };
  main().querySelector('.editor-toolbar').onclick = (e) => { const b = e.target.closest('[data-md]'); if (b) ACTIONS[b.dataset.md](); };

  const uploadFiles = async (files) => {
    for (const f of files) {
      try {
        toast(`Envoi de ${f.name}…`);
        const r = await api.upload(f);
        wrap(r.type?.startsWith('image/') ? `![${r.name}](${r.url})` : `[${r.name}](${r.url})`);
        toast('Fichier ajouté');
      } catch (err) { toast(err.message, true); }
    }
  };
  $('#file-input').onchange = (e) => uploadFiles([...e.target.files]);
  ta.addEventListener('dragover', (e) => { e.preventDefault(); ta.classList.add('dragover'); });
  ta.addEventListener('dragleave', () => ta.classList.remove('dragover'));
  ta.addEventListener('drop', (e) => { e.preventDefault(); ta.classList.remove('dragover'); uploadFiles([...e.dataTransfer.files]); });
  ta.addEventListener('paste', (e) => { const f = [...e.clipboardData.files]; if (f.length) { e.preventDefault(); uploadFiles(f); } });
  ta.addEventListener('keydown', (e) => {
    if (e.key === 'Tab') { e.preventDefault(); wrap('  '); }
  });

  const save = async () => {
    const payload = {
      title: $('#title-input').value, body: ta.value, tags: $('#f-tags').value,
      visibility: $('#f-vis').value, space_id: $('#f-space').value, owner: $('#f-owner').value,
      note: $('#f-note').value, base_version: page.version,
    };
    if (payload.visibility === 'public' && page.visibility !== 'public' && !(await ask('Cette page sera visible publiquement (phase 2). Confirmer ?', 'Rendre publique'))) return;
    try {
      $('#save-btn').disabled = true;
      const saved = slug ? await api.save(slug, payload) : await api.create({ ...payload, slug: draft?._slug });
      state.dirty = false; toast('Page enregistrée');
      await refreshIndex(); location.hash = `#/p/${saved.slug}`;
    } catch (err) {
      toast(err.message, true); $('#save-btn').disabled = false;
    }
  };
  $('#save-btn').onclick = save;
  editorSave = save;
  if (slug) $('#del-btn').onclick = async () => {
    if (!(await ask(`Supprimer « ${page.title} » ? L'historique reste conservé côté serveur.`, 'Supprimer'))) return;
    await api.remove(slug); state.dirty = false; toast('Page supprimée'); await refreshIndex(); location.hash = '#/';
  };
  $('#cancel-btn').onclick = () => { state.dirty = false; };
}
let editorSave = null;

function pickPage(cb) {
  const d = $('#dialog');
  d.innerHTML = `<h3>Lier une page</h3><label class="field">Rechercher<input id="pp" autofocus placeholder="Titre…"></label><div class="list" id="pp-list" style="max-height:300px;overflow:auto"></div><div class="row"><button class="btn" id="pp-x">Fermer</button></div>`;
  const draw = (q) => {
    const n = q.toLowerCase();
    $('#pp-list').innerHTML = state.pages.filter((p) => p.title.toLowerCase().includes(n) || p.slug.includes(n)).slice(0, 30)
      .map((p) => `<a href="#" data-s="${p.slug}"><span>${esc(p.title)}</span><span class="when">${p.slug}</span></a>`).join('');
  };
  draw(''); d.showModal();
  $('#pp').oninput = (e) => draw(e.target.value);
  $('#pp-list').onclick = (e) => { const a = e.target.closest('[data-s]'); if (a) { e.preventDefault(); d.close(); cb(a.dataset.s); } };
  $('#pp-x').onclick = () => d.close();
}

// ── Historique ──
function lineDiff(a, b) {
  const A = a.split('\n'), B = b.split('\n'); const n = A.length, m = B.length;
  if (n * m > 4e6) return [{ t: 'same', s: '(différence trop volumineuse pour être affichée)' }];
  const L = Array.from({ length: n + 1 }, () => new Uint32Array(m + 1));
  for (let i = n - 1; i >= 0; i--) for (let j = m - 1; j >= 0; j--) L[i][j] = A[i] === B[j] ? L[i + 1][j + 1] + 1 : Math.max(L[i + 1][j], L[i][j + 1]);
  const out = []; let i = 0, j = 0;
  while (i < n && j < m) { if (A[i] === B[j]) { out.push({ t: 'same', s: A[i] }); i++; j++; } else if (L[i + 1][j] >= L[i][j + 1]) out.push({ t: 'del', s: A[i++] }); else out.push({ t: 'add', s: B[j++] }); }
  while (i < n) out.push({ t: 'del', s: A[i++] }); while (j < m) out.push({ t: 'add', s: B[j++] });
  return out;
}

async function viewHistory(slug) {
  state.current = slug; renderSidebar();
  const [page, versions] = await Promise.all([api.page(slug), api.versions(slug)]);
  main().innerHTML = `
    <div class="crumbs"><a href="#/">Accueil</a> / <a href="#/p/${slug}">${esc(page.title)}</a></div>
    <h1 class="page-title">Historique</h1>
    <div class="history">
      <div class="list" id="vlist">${versions.map((v) => `<a href="#" data-v="${v.version}"><span class="v">v${v.version}</span><span>${esc(v.note || '—')}<br><span class="sp">${who(v.updated_by)} · ${ago(v.updated_at)}</span></span></a>`).join('')}</div>
      <div id="vview"></div>
    </div>`;
  let mode = 'diff';
  const show = async (v) => {
    main().querySelectorAll('#vlist a').forEach((a) => a.classList.toggle('sel', +a.dataset.v === v));
    const cur = await api.version(slug, v);
    const prev = v > 1 ? await api.version(slug, v - 1).catch(() => null) : null;
    const body = mode === 'diff'
      ? `<div class="diff">${lineDiff(prev?.body || '', cur.body).map((d) => `<div class="${d.t}">${esc(d.s) || '&nbsp;'}</div>`).join('')}</div>`
      : `<div class="md">${renderMarkdown(cur.body)}</div>`;
    $('#vview').innerHTML = `<div class="diff-head"><div class="seg"><button data-m="diff" class="${mode === 'diff' ? 'on' : ''}">Changements</button><button data-m="read" class="${mode === 'read' ? 'on' : ''}">Lecture</button></div>
      <span style="color:var(--dim);font-size:13px">v${v}${prev ? ` comparée à v${v - 1}` : ' (création)'}</span>
      ${v !== page.version ? `<button class="btn" style="margin-left:auto" id="restore">Restaurer cette version</button>` : ''}</div>${body}`;
    $('#vview .seg').onclick = (e) => { const b = e.target.closest('[data-m]'); if (b) { mode = b.dataset.m; show(v); } };
    const r = $('#restore');
    if (r) r.onclick = async () => {
      if (!(await ask(`Restaurer la v${v} ? Une nouvelle version sera créée.`, 'Restaurer'))) return;
      await api.save(slug, { ...page, title: cur.title, body: cur.body, tags: cur.tags, note: `Restauration de la v${v}`, base_version: page.version });
      toast('Version restaurée'); await refreshIndex(); location.hash = `#/p/${slug}`;
    };
  };
  $('#vlist').onclick = (e) => { const a = e.target.closest('[data-v]'); if (a) { e.preventDefault(); show(+a.dataset.v); } };
  if (versions.length) show(versions[0].version);
}

async function viewSearch(q) {
  state.current = null; renderSidebar();
  const hits = await api.search(q);
  main().innerHTML = `
    <div class="crumbs"><a href="#/">Accueil</a></div>
    <h1 class="page-title">Recherche : « ${esc(q)} »</h1>
    <p style="color:var(--dim)">${hits.length} résultat${hits.length > 1 ? 's' : ''}</p>
    ${hits.map((h) => `<div class="search-hit"><a href="#/p/${h.slug}">${esc(h.title)}</a> <span class="tag">${esc(spaceById(h.space_id).name)}</span><div class="x">${hl(h.excerpt)}</div></div>`).join('') || '<div class="empty">Rien trouvé. Essayez un autre mot, ou créez la page qui manque.</div>'}`;
}
const cleanMd = (s) => String(s || '').replace(/\[\[\s*(?:Catégorie|Categorie|Category)\s*:[^\]]*\]\]/gi, '').replace(/\[\[[^[\]:|]+?::([^\]|]+?)(?:\|([^\]]*))?\]\]/g, (m, v, l) => l ?? v).replace(/\[\[([a-z0-9-]+)(?:\|[^\]]+)?\]\]/g, '$1').replace(/^\s*[>#]+\s*/gm, '').replace(/(^|\s)#{1,6}\s/g, '$1').replace(/\*\*|__|`|\|?-{3,}\|?|- \[[ x]\]|\[!\w+\]/g, '').replace(/\s*\|\s*/g, ' · ').replace(/(·\s*)+/g, '· ').replace(/\s+/g, ' ').trim();
const hl = (s) => esc(cleanMd(s)).replace(/⟦/g, '<mark>').replace(/⟧/g, '</mark>');

// ─────────────────────────────────────────────────────────────
//  Recherche instantanée (barre du haut)
// ─────────────────────────────────────────────────────────────
const sInput = $('#search'), sPop = $('#search-results');
let sTimer, sIdx = -1;
sInput.addEventListener('input', () => {
  clearTimeout(sTimer);
  const q = sInput.value.trim();
  if (q.length < 2) { sPop.hidden = true; return; }
  sTimer = setTimeout(async () => {
    const hits = (await api.search(q)).slice(0, 8); sIdx = -1;
    sPop.innerHTML = hits.map((h) => `<a href="#/p/${h.slug}"><div class="t">${esc(h.title)}</div><div class="x">${hl(h.excerpt)}</div></a>`).join('')
      + `<a href="#/search?q=${encodeURIComponent(q)}"><div class="x">Voir tous les résultats →</div></a>`;
    sPop.hidden = false;
  }, 160);
});
sInput.addEventListener('keydown', (e) => {
  const items = [...sPop.querySelectorAll('a')];
  if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
    e.preventDefault(); sIdx = (sIdx + (e.key === 'ArrowDown' ? 1 : -1) + items.length) % items.length;
    items.forEach((a, i) => a.classList.toggle('active', i === sIdx));
  } else if (e.key === 'Enter') {
    e.preventDefault();
    location.hash = sIdx >= 0 && items[sIdx] ? items[sIdx].getAttribute('href') : `#/search?q=${encodeURIComponent(sInput.value.trim())}`;
    closeSearch();
  } else if (e.key === 'Escape') closeSearch();
});
sPop.addEventListener('click', () => closeSearch());
const closeSearch = () => { sPop.hidden = true; sInput.value = ''; sInput.blur(); };
document.addEventListener('click', (e) => { if (!e.target.closest('.search-wrap')) sPop.hidden = true; if (!e.target.closest('.menu-wrap')) $('#menu').hidden = true; });

// ─────────────────────────────────────────────────────────────
//  Menu, raccourcis
// ─────────────────────────────────────────────────────────────
$('#new-page').onclick = () => (location.hash = '#/new');
$('#nav-toggle').onclick = () => $('#sidebar').classList.toggle('open');
$('#menu-btn').onclick = () => ($('#menu').hidden = !$('#menu').hidden);
$('#menu').onclick = async (e) => {
  const act = e.target.closest('[data-act]')?.dataset.act; if (!act) return;
  $('#menu').hidden = true;
  const d = $('#dialog');
  if (act === 'export') {
    const a = document.createElement('a'); a.href = api.exportUrl(); a.download = `jfexp-wiki-export-${new Date().toISOString().slice(0, 10)}.json`; a.click();
  }
  if (act === 'reset' && api.reset) api.reset();
  if (act === 'shortcuts') {
    d.innerHTML = `<h3>Raccourcis clavier</h3><table>
      <tr><td><kbd>/</kbd></td><td>Rechercher</td></tr><tr><td><kbd>N</kbd></td><td>Nouvelle page</td></tr>
      <tr><td><kbd>E</kbd></td><td>Modifier la page affichée</td></tr><tr><td><kbd>Ctrl</kbd>+<kbd>S</kbd></td><td>Enregistrer</td></tr>
      <tr><td><kbd>Échap</kbd></td><td>Fermer</td></tr></table>
      <h3 style="margin-top:18px">Syntaxe utile</h3><table style="font-family:var(--f-mono);font-size:13px">
      <tr><td>[[slug]]</td><td>lien vers une page</td></tr><tr><td>[[slug|texte]]</td><td>lien avec libellé</td></tr>
      <tr><td>&gt; [!NOTE]</td><td>encadré (NOTE, TIP, WARNING, TODO)</td></tr><tr><td>[[Propriété::valeur]]</td><td>annotation sémantique</td></tr><tr><td>[[Catégorie:Nom]]</td><td>catégorie de la page</td></tr><tr><td>{{#ask: … }}</td><td>requête (voir la page « Wiki sémantique »)</td></tr><tr><td>- [ ]</td><td>case à cocher</td></tr></table>
      <div class="row"><button class="btn" onclick="this.closest('dialog').close()">Fermer</button></div>`;
    d.showModal();
  }
  if (act === 'new-space') {
    d.innerHTML = `<h3>Nouvel espace</h3>
      <label class="field">Nom<input id="ns-name" placeholder="ex. Déploiements terrain"></label>
      <label class="field">Description<input id="ns-desc"></label>
      <label class="field">Symbole<input id="ns-icon" value="◆" maxlength="2"></label>
      <div class="row"><button class="btn" id="ns-x">Annuler</button><button class="btn btn-primary" id="ns-ok">Créer</button></div>`;
    d.showModal();
    $('#ns-x').onclick = () => d.close();
    $('#ns-ok').onclick = async () => {
      const name = $('#ns-name').value.trim(); if (!name) return;
      try { const r = await api.createSpace({ name, description: $('#ns-desc').value, icon: $('#ns-icon').value }); d.close(); await refreshIndex(); location.hash = `#/s/${r.id}`; }
      catch (err) { toast(err.message, true); }
    };
  }
};

document.addEventListener('keydown', (e) => {
  if ((e.ctrlKey || e.metaKey) && e.key === 's' && editorSave && location.hash.match(/\/edit$|^#\/new/)) { e.preventDefault(); editorSave(); return; }
  if (e.target.closest('input, textarea, select') || e.ctrlKey || e.metaKey || e.altKey || $('#dialog').open) return;
  if (e.key === '/') { e.preventDefault(); sInput.focus(); }
  else if (e.key === 'n' && isMember() && !READER) location.hash = '#/new';
  else if (e.key === 'e' && state.current && isMember() && !location.hash.endsWith('/edit')) location.hash = `#/p/${state.current}/edit`;
});

window.addEventListener('beforeunload', (e) => { if (state.dirty) { e.preventDefault(); e.returnValue = ''; } });

// ─────────────────────────────────────────────────────────────
//  Routeur (hash)
// ─────────────────────────────────────────────────────────────
let lastHash = location.hash;
async function route() {
  if (state.dirty) {
    const target = location.hash;
    history.replaceState(null, '', lastHash || '#/');
    if (!(await ask('Des modifications ne sont pas enregistrées. Quitter quand même ?', 'Quitter'))) return;
    state.dirty = false; history.replaceState(null, '', target);
  }
  state.dirty = false; editorSave = null; lastHash = location.hash;
  const [path, qs] = (location.hash.slice(1) || '/').split('?');
  const params = new URLSearchParams(qs || '');
  const parts = path.split('/').filter(Boolean);
  window.scrollTo(0, 0);
  try {
    if (!parts.length) await viewHome();
    else if (parts[0] === 's') await viewSpace(parts[1]);
    else if (parts[0] === 'categorie') viewCategory(decodeURIComponent(parts.slice(1).join('/')));
    else if (parts[0] === 'categories') viewCategories();
    else if (parts[0] === 'proprietes') viewProperties();
    else if (parts[0] === 'propriete') viewProperty(decodeURIComponent(parts.slice(1).join('/')), params.get('v'));
    else if (parts[0] === 'requete') viewAskPage(params);
    else if (parts[0] === 'bibliotheque') { state.current = null; renderSidebar(); await viewLibrary(libCtx()); }
    else if (parts[0] === 'suivi' && isMember() && !READER) { state.current = null; renderSidebar(); await viewSuivi(suiviCtx(), +params.get('item') || null); }
    else if (parts[0] === 'search') await viewSearch(params.get('q') || '');
    else if (parts[0] === 'new') viewNew(params);
    else if (parts[0] === 'p' && parts[2] === 'edit' && isMember()) await viewEditor(parts[1]);
    else if (parts[0] === 'p' && parts[2] === 'history' && isMember()) await viewHistory(parts[1]);
    else if (parts[0] === 'p') await viewPage(parts[1]);
    else await viewHome();
  } catch (err) {
    main().innerHTML = `<div class="empty">${esc(err.message)}</div>`;
  }
  main().focus({ preventScroll: true });
}
window.addEventListener('hashchange', route);

// ─────────────────────────────────────────────────────────────
//  Démarrage
// ─────────────────────────────────────────────────────────────
(async function init() {
  if (READER) document.body.classList.add('reader');
  try {
    state.me = await api.me();
    if (!state.me?.role) throw new Error('API absente');
  } catch {
    api = makeDemo(); state.me = await api.me();
    $('#demo-banner').hidden = false;
    const b = document.createElement('button'); b.dataset.act = 'reset'; b.textContent = 'Réinitialiser la démo'; $('#menu').appendChild(b);
  }
  if (!isMember()) document.body.classList.add('readonly');
  $('#user').textContent = READER ? '' : `${who(state.me.email)}${isMember() ? '' : ' · lecture'}`;
  await refreshIndex();
  route();
})();
