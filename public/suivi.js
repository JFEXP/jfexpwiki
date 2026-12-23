// JFEXP Wiki — module « Suivi des développements et correctifs »
// Remplace le tableur de suivi : liste filtrable, tableau par statut, fiche avec historique, import du tableur.

export const STATUS = { a_faire: 'À faire', en_cours: 'En cours', en_test: 'En test', livre: 'Livré' };
export const DECISION = { etude: 'À étudier', retenu: 'Retenu', attente: 'En attente', refuse: 'Refusé' };
export const KIND = { evolution: 'Évolution', correctif: 'Correctif' };
const PRIOS = ['', 'P1', 'P2', 'P3'];
const PREF_KEY = 'jfexp-wiki-suivi-prefs';

let ctx;            // helpers fournis par app.js
let items = [];
let prefs = loadPrefs();

function loadPrefs() {
  const d = { view: 'liste', q: '', f: {}, sort: ['id', 1], hidden: true };
  try { return { ...d, ...JSON.parse(localStorage.getItem(PREF_KEY) || '{}') }; } catch { return d; }
}
function savePrefs() { try { localStorage.setItem(PREF_KEY, JSON.stringify(prefs)); } catch { /* indisponible */ } }

const norm = (s) => String(s ?? '').toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
const distinct = (k) => [...new Set(items.map((x) => x[k]).filter(Boolean))].sort((a, b) => String(a).localeCompare(String(b), 'fr'));
const isHidden = (x) => x.decision === 'refuse' || x.duplicate_of;

function filtered() {
  const q = norm(prefs.q).split(/\s+/).filter(Boolean);
  const out = items.filter((x) => {
    if (prefs.hidden && isHidden(x) && prefs.f.decision !== 'refuse') return false;
    for (const [k, v] of Object.entries(prefs.f)) if (v && String(x[k] ?? '') !== v) return false;
    if (q.length) {
      const hay = norm(`#${x.id} ${x.title} ${x.sensitive ? '' : x.details} ${x.domain} ${x.target} ${x.assignee} ${x.requester} ${x.source}`);
      if (!q.every((t) => hay.includes(t))) return false;
    }
    return true;
  });
  const [key, dir] = prefs.sort;
  const order = { status: Object.keys(STATUS), decision: Object.keys(DECISION), priority: ['P1', 'P2', 'P3', ''] };
  return out.sort((a, b) => {
    const va = order[key] ? order[key].indexOf(a[key] ?? '') : a[key] ?? '';
    const vb = order[key] ? order[key].indexOf(b[key] ?? '') : b[key] ?? '';
    return (typeof va === 'number' && typeof vb === 'number' ? va - vb : String(va).localeCompare(String(vb), 'fr', { numeric: true })) * dir;
  });
}

const chip = (cls, label) => `<span class="sv-chip ${cls}">${ctx.esc(label)}</span>`;
const statusChip = (x) => chip('st-' + x.status, STATUS[x.status]);
const decisionChip = (x) => x.decision === 'retenu' ? '' : chip('de-' + x.decision, DECISION[x.decision]);
const kindChip = (x) => x.kind === 'correctif' ? chip('ki-correctif', 'Correctif') : '';
const detailsText = (x) => x.sensitive ? '<em class="sv-masked">Détail masqué — élément sensible</em>' : ctx.esc(x.details);

// ─────────────────────────────────────────────────────────────
export async function viewSuivi(c, openId) {
  ctx = c;
  items = await ctx.api.items();
  render();
  if (openId && items.some((x) => x.id === openId)) openItem(openId);
}

function render() {
  const { esc } = ctx;
  const list = filtered();
  const all = items.filter((x) => !isHidden(x));
  const count = (st) => all.filter((x) => x.status === st).length;
  const sel = (k, label, values, labels) => `<label class="sv-f"><span>${label}</span><select data-f="${k}"><option value="">Tous</option>${values.map((v) => `<option value="${esc(v)}" ${prefs.f[k] === String(v) ? 'selected' : ''}>${esc(labels ? labels[v] : v)}</option>`).join('')}</select></label>`;
  const anyFilter = prefs.q || Object.values(prefs.f).some(Boolean);

  ctx.main().innerHTML = `
    <div class="sv">
      <div class="sv-head">
        <div>
          <div class="crumbs"><a href="#/">Accueil</a></div>
          <h1 class="page-title" style="margin:0">Suivi des développements</h1>
          <div class="sv-kpis">${Object.entries(STATUS).map(([k, v]) => `<button class="sv-kpi st-${k}" data-kpi="${k}"><strong>${count(k)}</strong> ${v}</button>`).join('')}</div>
        </div>
        <div class="sv-actions">
          <div class="seg"><button data-view="liste" class="${prefs.view === 'liste' ? 'on' : ''}">Liste</button><button data-view="tableau" class="${prefs.view === 'tableau' ? 'on' : ''}">Tableau</button></div>
          <button class="btn" id="sv-import">Importer un tableur</button>
          <button class="btn" id="sv-export" title="Exporter la vue filtrée">Exporter</button>
          <button class="btn btn-primary" id="sv-new">+ Élément</button>
        </div>
      </div>
      <div class="sv-filters">
        <input id="sv-q" type="search" placeholder="Filtrer : mot-clé, #réf, personne…" value="${esc(prefs.q)}">
        ${sel('target', 'Cible', distinct('target'))}
        ${sel('domain', 'Atelier', distinct('domain'))}
        ${sel('kind', 'Type', Object.keys(KIND), KIND)}
        ${sel('status', 'Statut', Object.keys(STATUS), STATUS)}
        ${sel('decision', 'Décision', Object.keys(DECISION), DECISION)}
        ${sel('assignee', 'Qui fait', distinct('assignee'))}
        ${sel('requester', 'Qui dit', distinct('requester'))}
        <label class="sv-check"><input type="checkbox" id="sv-hidden" ${prefs.hidden ? '' : 'checked'}> Refusés et doublons</label>
        ${anyFilter ? '<button class="btn btn-ghost" id="sv-reset">Réinitialiser</button>' : ''}
      </div>
      <div class="sv-count">${list.length} élément${list.length > 1 ? 's' : ''}${list.length !== items.length ? ` sur ${items.length}` : ''}</div>
      <div id="sv-body">${prefs.view === 'tableau' ? board(list) : table(list)}</div>
    </div>`;
  bind();
}

function table(list) {
  const { esc } = ctx;
  if (!list.length) return emptyState();
  const cols = [['id', 'Réf.'], ['title', 'Fonction'], ['domain', 'Atelier'], ['target', 'Cible'], ['status', 'Statut'], ['priority', 'Prio.'], ['requester', 'Qui dit'], ['assignee', 'Qui fait']];
  const [sk, sd] = prefs.sort;
  return `<div class="scroll"><table class="sv-table">
    <thead><tr>${cols.map(([k, l]) => `<th data-sort="${k}" class="${sk === k ? (sd > 0 ? 'asc' : 'desc') : ''}">${l}</th>`).join('')}</tr></thead>
    <tbody>${list.map((x) => `<tr data-id="${x.id}" tabindex="0" class="${isHidden(x) ? 'dim' : ''}">
      <td class="sv-ref">#${x.id}</td>
      <td class="sv-title"><strong>${esc(x.title)}</strong> ${kindChip(x)} ${decisionChip(x)} ${x.duplicate_of ? chip('de-refuse', `doublon de #${x.duplicate_of}`) : ''}${x.details || x.sensitive ? `<div class="sv-det">${detailsText(x)}</div>` : ''}</td>
      <td>${esc(x.domain)}</td><td>${esc(x.target)}</td><td>${statusChip(x)}</td>
      <td>${x.priority ? chip('pr-' + x.priority, x.priority) : ''}</td>
      <td>${esc(x.requester)}</td><td>${esc(x.assignee)}</td></tr>`).join('')}</tbody></table></div>`;
}

function board(list) {
  const { esc } = ctx;
  return `<div class="sv-board">${Object.entries(STATUS).map(([k, v]) => {
    const col = list.filter((x) => x.status === k);
    return `<section class="sv-col" data-status="${k}"><h3 class="st-${k}">${v}<span>${col.length}</span></h3>
      ${col.map((x) => `<article class="sv-card ${isHidden(x) ? 'dim' : ''}" draggable="true" data-id="${x.id}" tabindex="0">
        <div class="sv-card-top"><span class="sv-ref">#${x.id}</span>${x.priority ? chip('pr-' + x.priority, x.priority) : ''}${kindChip(x)}${decisionChip(x)}</div>
        <div class="sv-card-t">${esc(x.title)}</div>
        <div class="sv-card-meta">${[x.target, x.domain].filter(Boolean).map(esc).join(' · ')}${x.assignee ? `<span class="sv-who">${esc(x.assignee)}</span>` : ''}</div>
      </article>`).join('') || '<div class="sv-drop">Déposer ici</div>'}
    </section>`;
  }).join('')}</div>`;
}

function emptyState() {
  return items.length
    ? '<div class="empty">Aucun élément ne correspond aux filtres.</div>'
    : '<div class="empty"><p>Le suivi est vide.</p><p>Importez votre tableur de suivi ou créez un premier élément.</p></div>';
}

function bind() {
  const { $, main } = ctx; const root = main();
  let qTimer;
  $('#sv-q').oninput = (e) => { clearTimeout(qTimer); qTimer = setTimeout(() => { prefs.q = e.target.value; savePrefs(); rerenderBody(); }, 150); };
  root.querySelectorAll('[data-f]').forEach((s) => (s.onchange = () => { prefs.f[s.dataset.f] = s.value; savePrefs(); render(); }));
  $('#sv-hidden').onchange = (e) => { prefs.hidden = !e.target.checked; savePrefs(); render(); };
  const reset = $('#sv-reset'); if (reset) reset.onclick = () => { prefs.q = ''; prefs.f = {}; savePrefs(); render(); };
  root.querySelectorAll('[data-view]').forEach((b) => (b.onclick = () => { prefs.view = b.dataset.view; savePrefs(); render(); }));
  root.querySelectorAll('[data-kpi]').forEach((b) => (b.onclick = () => { prefs.f.status = prefs.f.status === b.dataset.kpi ? '' : b.dataset.kpi; savePrefs(); render(); }));
  $('#sv-new').onclick = () => openItem(null);
  $('#sv-import').onclick = openImport;
  $('#sv-export').onclick = exportCsv;
  bindBody();
}

function rerenderBody() {
  const list = filtered();
  ctx.$('#sv-body').innerHTML = prefs.view === 'tableau' ? board(list) : table(list);
  ctx.$('.sv-count').textContent = `${list.length} élément${list.length > 1 ? 's' : ''}${list.length !== items.length ? ` sur ${items.length}` : ''}`;
  bindBody();
}

function bindBody() {
  const body = ctx.$('#sv-body');
  body.onclick = (e) => {
    const th = e.target.closest('[data-sort]');
    if (th) { const k = th.dataset.sort; prefs.sort = [k, prefs.sort[0] === k ? -prefs.sort[1] : 1]; savePrefs(); rerenderBody(); return; }
    const row = e.target.closest('[data-id]'); if (row) openItem(+row.dataset.id);
  };
  body.onkeydown = (e) => { if (e.key === 'Enter') { const row = e.target.closest('[data-id]'); if (row) openItem(+row.dataset.id); } };
  // Glisser-déposer entre colonnes du tableau
  body.querySelectorAll('.sv-card').forEach((c) => (c.ondragstart = (e) => { e.dataTransfer.setData('text/plain', c.dataset.id); c.classList.add('dragging'); }));
  body.querySelectorAll('.sv-col').forEach((col) => {
    col.ondragover = (e) => { e.preventDefault(); col.classList.add('over'); };
    col.ondragleave = () => col.classList.remove('over');
    col.ondrop = async (e) => {
      e.preventDefault(); col.classList.remove('over');
      const id = +e.dataTransfer.getData('text/plain'); const x = items.find((i) => i.id === id);
      if (!x || x.status === col.dataset.status) return rerenderBody();
      try { Object.assign(x, await ctx.api.saveItem(id, { ...x, status: col.dataset.status })); ctx.toast(`#${id} → ${STATUS[col.dataset.status]}`); }
      catch (err) { ctx.toast(err.message, true); }
      render();
    };
  });
}

// ── Fiche d'un élément ──
async function openItem(id) {
  const { esc, $ } = ctx;
  const x = id ? items.find((i) => i.id === id) : { title: '', details: '', domain: prefs.f.domain || '', target: prefs.f.target || '', kind: 'evolution', decision: 'etude', status: 'a_faire', priority: '', requester: '', assignee: '', duplicate_of: null, source: '', page_slug: '', sensitive: 0 };
  if (!x) return;
  const opts = (map, v) => Object.entries(map).map(([k, l]) => `<option value="${k}" ${v === k ? 'selected' : ''}>${l}</option>`).join('');
  const dl = (idn, k) => `<datalist id="${idn}">${distinct(k).map((v) => `<option value="${esc(v)}">`).join('')}</datalist>`;
  const d = $('#dialog'); d.classList.add('drawer');
  d.innerHTML = `
    <form class="sv-form" method="dialog">
      <div class="sv-form-head"><h3>${id ? `Élément #${id}` : 'Nouvel élément'}</h3><button type="button" class="icon-btn" data-close aria-label="Fermer">×</button></div>
      <label class="field">Fonction<input name="title" required value="${esc(x.title)}" placeholder="Ce qu'il faut faire, en une ligne"></label>
      <label class="field">Commentaires
        ${x.sensitive && id ? `<div class="sv-masked-box"><em>Détail masqué — élément sensible.</em> <button type="button" class="btn btn-ghost" id="sv-reveal">Afficher</button></div><textarea name="details" rows="5" hidden>${esc(x.details)}</textarea>` : `<textarea name="details" rows="5">${esc(x.details)}</textarea>`}
      </label>
      <div class="sv-grid">
        <label class="field">Atelier<input name="domain" list="dl-domain" value="${esc(x.domain)}"></label>
        <label class="field">Cible<input name="target" list="dl-target" value="${esc(x.target)}" placeholder="ODN5, Patchbay…"></label>
        <label class="field">Type<select name="kind">${opts(KIND, x.kind)}</select></label>
        <label class="field">Priorité<select name="priority">${PRIOS.map((p) => `<option ${x.priority === p ? 'selected' : ''} value="${p}">${p || '—'}</option>`).join('')}</select></label>
        <label class="field">Décision<select name="decision">${opts(DECISION, x.decision)}</select></label>
        <label class="field">Statut<select name="status">${opts(STATUS, x.status)}</select></label>
        <label class="field">Qui dit<input name="requester" list="dl-req" value="${esc(x.requester)}"></label>
        <label class="field">Qui fait<input name="assignee" list="dl-ass" value="${esc(x.assignee)}"></label>
        <label class="field">Doublon de (réf.)<input name="duplicate_of" inputmode="numeric" value="${x.duplicate_of ?? ''}" placeholder="—"></label>
        <label class="field">Source<input name="source" list="dl-src" value="${esc(x.source)}" placeholder="RETEX, demande client…"></label>
        <label class="field sv-wide">Page du wiki liée<select name="page_slug"><option value="">—</option>${ctx.state.pages.map((p) => `<option value="${p.slug}" ${x.page_slug === p.slug ? 'selected' : ''}>${esc(p.title)}</option>`).join('')}</select></label>
      </div>
      <label class="sv-check"><input type="checkbox" name="sensitive" ${x.sensitive ? 'checked' : ''}> Élément sensible : masquer les commentaires dans les listes</label>
      ${dl('dl-domain', 'domain')}${dl('dl-target', 'target')}${dl('dl-req', 'requester')}${dl('dl-ass', 'assignee')}${dl('dl-src', 'source')}
      <div class="row">
        ${id ? '<button type="button" class="btn btn-ghost btn-danger" id="sv-del">Supprimer</button><span style="flex:1"></span>' : ''}
        <button type="button" class="btn" data-close>Annuler</button>
        <button type="submit" class="btn btn-primary">Enregistrer</button>
      </div>
      ${id ? `<div class="sv-meta">Modifié ${ctx.ago(x.updated_at)} par ${esc(ctx.who(x.updated_by))}${x.delivered_at ? ` · livré ${ctx.ago(x.delivered_at)}` : ''}</div><div class="sv-hist" id="sv-hist"></div>` : ''}
    </form>`;
  d.showModal();
  const form = d.querySelector('form');
  d.querySelectorAll('[data-close]').forEach((b) => (b.onclick = () => closeDrawer()));
  d.onclose = () => d.classList.remove('drawer');
  const rv = d.querySelector('#sv-reveal');
  if (rv) rv.onclick = () => { rv.parentElement.remove(); form.details.hidden = false; form.details.focus(); };
  if (!id) form.title.focus();
  form.onsubmit = async (e) => {
    e.preventDefault();
    const fd = new FormData(form);
    const data = Object.fromEntries(fd.entries());
    data.sensitive = form.sensitive.checked ? 1 : 0;
    data.duplicate_of = data.duplicate_of ? Number(String(data.duplicate_of).replace('#', '')) || null : null;
    if (!data.title.trim()) return ctx.toast('Intitulé obligatoire', true);
    try {
      const saved = id ? await ctx.api.saveItem(id, { ...x, ...data }) : await ctx.api.createItem(data);
      if (id) Object.assign(x, saved); else items.push(saved);
      closeDrawer(); ctx.toast(id ? 'Élément mis à jour' : `Élément #${saved.id} créé`); render();
    } catch (err) { ctx.toast(err.message, true); }
  };
  const del = d.querySelector('#sv-del');
  if (del) del.onclick = async () => {
    closeDrawer();
    if (!(await ctx.ask(`Supprimer l'élément #${id} « ${x.title} » ?`, 'Supprimer'))) return openItem(id);
    await ctx.api.deleteItem(id); items = items.filter((i) => i.id !== id); ctx.toast('Élément supprimé'); render();
  };
  if (id) {
    const LBL = { title: 'fonction', details: 'commentaires', domain: 'atelier', target: 'cible', kind: 'type', decision: 'décision', status: 'statut', priority: 'priorité', requester: 'qui dit', assignee: 'qui fait', duplicate_of: 'doublon de', source: 'source', page_slug: 'page', sensitive: 'sensible' };
    const fmt = (k, v) => (k === 'status' ? STATUS[v] : k === 'decision' ? DECISION[v] : k === 'kind' ? KIND[v] : k === 'sensitive' ? (v ? 'oui' : 'non') : v) || '—';
    ctx.api.itemHistory(id).then((h) => {
      const el = d.querySelector('#sv-hist'); if (!el || !h.length) return;
      el.innerHTML = `<h4>Historique</h4>${h.map((r) => {
        const ch = JSON.parse(r.changes);
        return `<div class="sv-h"><span>${ctx.ago(r.at)} · ${esc(ctx.who(r.by))}</span>${Object.entries(ch).map(([k, [a, b]]) => k === 'details' ? '<div>commentaires modifiés</div>' : `<div>${esc(LBL[k] || k)} : <s>${esc(fmt(k, a))}</s> → ${esc(fmt(k, b))}</div>`).join('')}</div>`;
      }).join('')}`;
    }).catch(() => {});
  }
}
function closeDrawer() { const d = ctx.$('#dialog'); if (d.open) d.close(); d.classList.remove('drawer'); }

// ── Import d'un tableur (xlsx / csv) ──
const H = (s) => norm(s).replace(/[^a-z0-9]+/g, ' ').trim();
const COLS = {
  id: ['ref', 'reference', 'id', 'n', 'num'], domain: ['atelier', 'domaine', 'domain'], where: ['ou', 'cible', 'target', 'version'],
  requester: ['qui dit', 'demandeur', 'requester'], assignee: ['qui fait', 'responsable', 'assignee'], done: ['fait', 'done'],
  double: ['double', 'doublon'], title: ['fonction', 'titre', 'intitule', 'title'], details: ['commentaires', 'commentaire', 'details', 'description'],
  kind: ['type', 'kind'], decision: ['decision'], status: ['statut', 'status'], priority: ['priorite', 'priority', 'prio'], source: ['source'],
};

export function mapRow(r, source) {
  const s = (v) => (v === null || v === undefined ? '' : String(v).trim());
  const yes = (v) => v === true || /^(vrai|true|oui|x|1|ok|yes)$/i.test(s(v));
  const it = { title: s(r.title), details: s(r.details), domain: s(r.domain).toUpperCase(), target: '', kind: 'evolution', decision: 'etude', status: 'a_faire', priority: '', requester: s(r.requester), assignee: '', duplicate_of: null, source, page_slug: '', sensitive: 0 };
  const idn = parseInt(s(r.id), 10); if (idn > 0) it.id = idn;

  // ATELIER : « FIX », « ODN5 FIX », « Fix ODN4 » → correctif (+ cible)
  if (/\bfix\b/i.test(it.domain)) {
    it.kind = 'correctif';
    const v = it.domain.match(/ODN\s*\d/i); if (v) it.target = v[0].toUpperCase().replace(/\s/g, '');
    it.domain = it.domain.replace(/\bFIX\b/i, '').replace(/ODN\s*\d/i, '').trim();
  }
  // OÙ ? : version cible ou décision
  const where = s(r.where); const W = where.toUpperCase();
  if (W === 'KO') it.decision = 'refuse';
  else if (W === 'OK') it.decision = 'retenu';
  else if (W === 'STBY') it.decision = 'attente';
  else if (W === 'DOUBLE') it.decision = 'refuse';
  else if (where) { it.target = where.replace(/\s*\/\s*/g, '/'); it.decision = 'retenu'; }

  // QUI FAIT ? : personne, priorité (P1…), réf. de doublon, ou « KO »
  const who = s(r.assignee);
  if (/^P\d$/i.test(who)) it.priority = who.toUpperCase();
  else if (/^\d+$/.test(who)) it.duplicate_of = +who;
  else if (who.toUpperCase() === 'KO') it.decision = 'refuse';
  else if (who) {
    const v = who.match(/^ODN\s*(\d)\s+/i);
    if (v) { it.target = it.target || `ODN${v[1]}`; it.assignee = who.slice(v[0].length).trim(); } else it.assignee = who;
  }
  if (yes(r.double)) { it.decision = 'refuse'; if (!it.duplicate_of && /^\d+$/.test(s(r.double))) it.duplicate_of = +s(r.double); }
  if (r.done !== undefined && r.done !== null && r.done !== '') {
    if (yes(r.done)) it.status = 'livre';
  }
  // Colonnes au format du wiki (ré-import d'un export)
  if (r.kind && /correctif/i.test(s(r.kind))) it.kind = 'correctif';
  const back = (map, v) => Object.keys(map).find((k) => norm(map[k]) === norm(v) || k === s(v));
  if (r.decision) it.decision = back(DECISION, r.decision) || it.decision;
  if (r.status) it.status = back(STATUS, r.status) || it.status;
  if (r.priority) it.priority = s(r.priority).toUpperCase();
  if (r.source) it.source = s(r.source);
  if (it.duplicate_of && it.decision === 'etude') it.decision = 'refuse';
  return it;
}

async function openImport() {
  const { $, esc } = ctx;
  const d = $('#dialog'); d.classList.remove('drawer');
  d.innerHTML = `<h3>Importer un tableur</h3>
    <p style="color:var(--dim);margin-top:0">Fichier .xlsx ou .csv, avec une ligne d'en-têtes. Les colonnes du tableur RETEX (REF, ATELIER, OÙ ?, QUI DIT ?, QUI FAIT ?, FAIT ?, DOUBLE, FONCTION, COMMENTAIRES) sont reconnues automatiquement. Le fichier est lu dans votre navigateur.</p>
    <label class="field">Fichier<input type="file" id="imp-file" accept=".xlsx,.xls,.csv"></label>
    <div id="imp-preview"></div>
    <div class="row"><button class="btn" data-x>Annuler</button><button class="btn btn-primary" id="imp-go" disabled>Importer</button></div>`;
  d.showModal();
  d.querySelector('[data-x]').onclick = () => d.close();
  let parsed = [];
  $('#imp-file').onchange = async (e) => {
    const file = e.target.files[0]; if (!file) return;
    const pv = $('#imp-preview'); pv.innerHTML = '<p class="sv-meta">Lecture…</p>';
    try {
      const XLSX = await import('./vendor/xlsx.mjs');
      const wb = XLSX.read(await file.arrayBuffer(), { type: 'array' });
      const ws = wb.Sheets[wb.SheetNames[0]];
      const rows = XLSX.utils.sheet_to_json(ws, { header: 1, defval: null, blankrows: false });
      const head = (rows[0] || []).map(H);
      const idx = {};
      for (const [k, names] of Object.entries(COLS)) { const i = head.findIndex((h) => names.includes(h)); if (i >= 0) idx[k] = i; }
      if (idx.title === undefined) throw new Error('Colonne « FONCTION » (ou « Titre ») introuvable dans la première feuille.');
      const defSource = file.name.replace(/\.[^.]+$/, '').replace(/[_-]+/g, ' ');
      const build = (source) => rows.slice(1).map((r) => Object.fromEntries(Object.entries(idx).map(([k, i]) => [k, r[i]]))).filter((r) => String(r.title ?? '').trim()).map((r) => mapRow(r, source));
      parsed = build(defSource);
      const by = (k, map) => Object.entries(parsed.reduce((a, x) => ((a[x[k] || '—'] = (a[x[k] || '—'] || 0) + 1), a), {})).sort((a, b) => b[1] - a[1]).map(([v, n]) => `${esc(map ? map[v] || v : v)} <b>${n}</b>`).join(' · ');
      const ids = parsed.map((x) => x.id).filter(Boolean); const clash = ids.filter((i) => items.some((x) => x.id === i)).length;
      pv.innerHTML = `
        <div class="sv-imp">
          <p><strong>${parsed.length} éléments</strong> lus dans la feuille « ${esc(wb.SheetNames[0])} » · colonnes reconnues : ${Object.keys(idx).length}</p>
          <p>Statut : ${by('status', STATUS)}</p>
          <p>Décision : ${by('decision', DECISION)}</p>
          <p>Type : ${by('kind', KIND)}</p>
          <p>Cible : ${by('target')}</p>
        </div>
        <label class="field">Source (appliquée à chaque élément)<input id="imp-src" value="${esc(defSource)}"></label>
        <label class="field">Mode<select id="imp-mode">
          <option value="merge">Fusionner : met à jour les réf. existantes${clash ? ` (${clash} déjà présentes)` : ''}, ajoute les autres</option>
          <option value="replace">Remplacer tout le suivi par ce fichier</option></select></label>`;
      $('#imp-src').oninput = (ev) => { parsed = build(ev.target.value); };
      $('#imp-go').disabled = false;
    } catch (err) { pv.innerHTML = `<p style="color:var(--danger)">${esc(err.message)}</p>`; $('#imp-go').disabled = true; }
  };
  $('#imp-go').onclick = async () => {
    const mode = $('#imp-mode').value;
    if (mode === 'replace') { d.close(); if (!(await ctx.ask(`Remplacer les ${items.length} éléments actuels par les ${parsed.length} du fichier ?`, 'Remplacer'))) return; }
    try {
      $('#imp-go') && ($('#imp-go').disabled = true);
      const r = await ctx.api.importItems(parsed, mode);
      if (d.open) d.close();
      ctx.toast(`${r.imported} éléments importés`);
      items = await ctx.api.items(); render();
    } catch (err) { ctx.toast(err.message, true); }
  };
}

// ── Export CSV de la vue filtrée ──
function exportCsv() {
  const rows = filtered();
  const cols = [['id', 'REF'], ['title', 'FONCTION'], ['details', 'COMMENTAIRES'], ['domain', 'ATELIER'], ['target', 'CIBLE'], ['kind', 'TYPE'], ['decision', 'DECISION'], ['status', 'STATUT'], ['priority', 'PRIORITE'], ['requester', 'QUI DIT'], ['assignee', 'QUI FAIT'], ['duplicate_of', 'DOUBLE'], ['source', 'SOURCE']];
  const val = (x, k) => (k === 'status' ? STATUS[x[k]] : k === 'decision' ? DECISION[x[k]] : k === 'kind' ? KIND[x[k]] : x[k] ?? '');
  const csv = [cols.map((c) => c[1]).join(';'), ...rows.map((x) => cols.map(([k]) => `"${String(val(x, k)).replace(/"/g, '""')}"`).join(';'))].join('\r\n');
  const a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob(['﻿' + csv], { type: 'text/csv;charset=utf-8' }));
  a.download = `suivi-${new Date().toLocaleDateString('fr-CA')}.csv`; a.click();
  ctx.toast(`${rows.length} éléments exportés`);
}

// ── Blocs réutilisés ailleurs dans le wiki ──
export async function linkedItems(c, slug) {
  ctx = c;
  try {
    const all = await c.api.items();
    const mine = all.filter((x) => x.page_slug === slug && !isHidden(x));
    if (!mine.length) return '';
    return `<div class="sv-linked"><h4>Suivi lié <a href="#/suivi">tout voir</a></h4>${mine.map((x) => `<a href="#/suivi?item=${x.id}"><span class="sv-ref">#${x.id}</span> ${c.esc(x.title)} ${statusChip(x)}</a>`).join('')}</div>`;
  } catch { return ''; }
}

export async function recentDelivered(c) {
  ctx = c;
  try {
    const all = await c.api.items();
    const done = all.filter((x) => x.status === 'livre' && x.delivered_at && !isHidden(x)).sort((a, b) => String(b.delivered_at).localeCompare(String(a.delivered_at))).slice(0, 6);
    const open = all.filter((x) => !isHidden(x) && x.status !== 'livre');
    if (!all.length) return '';
    return `<div class="section-title">Quoi de neuf · livré récemment <a href="#/suivi" style="float:right;text-transform:none;letter-spacing:0">${open.length} en cours ou à faire →</a></div>
      <div class="list">${done.map((x) => `<a href="#/suivi?item=${x.id}"><span class="sv-ref">#${x.id}</span><span>${c.esc(x.title)}</span><span class="sp">${c.esc(x.target)}</span><span class="when">${c.esc(x.assignee)}${x.delivered_at ? ' · ' + c.ago(x.delivered_at) : ''}</span></a>`).join('') || '<div class="empty">Rien de livré pour le moment.</div>'}</div>`;
  } catch { return ''; }
}
