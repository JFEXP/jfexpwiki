// JFEXP Wiki — Bibliothèque de documents de référence
// Chaque fichier déposé devient une page « fiche » annotée ([[Type::…]], [[Diffusion::…]]…) dans la catégorie
// « Document de référence ». Le texte des PDF est extrait dans le navigateur et ajouté à la recherche.

export const DOC_CAT = 'Document de référence';
export const DOC_SPACE = 'bibliotheque';
const DIFFUSIONS = ['Public', 'NATO Releasable to Public', 'NP — interne JFEXP'];
const PREF_KEY = 'jfexp-wiki-biblio-prefs';

let ctx;
let prefs = (() => { try { return { q: '', type: '', diffusion: '', format: '', ...JSON.parse(localStorage.getItem(PREF_KEY) || '{}') }; } catch { return { q: '', type: '', diffusion: '', format: '' }; } })();
const savePrefs = () => { try { localStorage.setItem(PREF_KEY, JSON.stringify(prefs)); } catch { /* indisponible */ } };
const norm = (s) => String(s ?? '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');

export const fmtSize = (n) => n < 1024 ? `${n} o` : n < 1048576 ? `${Math.round(n / 1024)} Ko` : `${(n / 1048576).toFixed(1).replace('.', ',')} Mo`;
const fmtOf = (name) => (name.split('.').pop() || '').toUpperCase().slice(0, 6);

// Devine type et référence à partir du nom de fichier (STANAG 4774, AJP-3.3, AAP-6…)
export function guess(name) {
  const base = name.replace(/\.[^.]+$/, '').replace(/[_]+/g, ' ').trim();
  const st = base.match(/\bSTANAG[\s-]*(\d{4})/i);
  if (st) return { title: base, type: 'STANAG', ref: `STANAG ${st[1]}` };
  const ap = base.match(/\b(AAP|AJP|ATP|AEP|AQAP|AMedP|ADatP|APP|AComP)[\s-]*(\d+(?:\.\d+)*[A-Z]?)/i);
  if (ap) return { title: base, type: 'Publication OTAN', ref: `${ap[1].toUpperCase()}-${ap[2]}` };
  return { title: base, type: '', ref: '' };
}

function fiche({ type, ref, edition, diffusion, format, size, url }) {
  const row = (k, p, v) => (v ? `| ${k} | [[${p}::${v}]] |\n` : '');
  return `| Propriété | Valeur |\n|---|---|\n${row('Type', 'Type', type)}${row('Référence', 'Référence', ref)}${row('Édition', 'Édition', edition)}${row('Diffusion', 'Diffusion', diffusion)}${row('Format', 'Format', format)}${row('Taille', 'Taille', size)}${row('Fichier', 'Fichier', url)}
## Résumé

> [!TODO]
> En trois lignes : ce que contient ce document et quand s'en servir.

[[Catégorie:${DOC_CAT}]]
`;
}

// ── Extraction du texte (PDF, texte brut) ──
async function extractText(file, onProgress) {
  const ext = fmtOf(file.name);
  if (['TXT', 'MD', 'CSV', 'XML', 'JSON'].includes(ext)) return (await file.text()).slice(0, 400000);
  if (ext !== 'PDF') return '';
  const pdfjs = await import('./vendor/pdf.min.mjs');
  pdfjs.GlobalWorkerOptions.workerSrc = new URL('./vendor/pdf.worker.min.mjs', import.meta.url).href;
  const doc = await pdfjs.getDocument({ data: new Uint8Array(await file.arrayBuffer()), isEvalSupported: false }).promise;
  const max = Math.min(doc.numPages, 400); let out = '';
  for (let i = 1; i <= max && out.length < 400000; i++) {
    const page = await doc.getPage(i);
    const tc = await page.getTextContent();
    out += tc.items.map((it) => it.str).join(' ') + '\n';
    if (onProgress && i % 5 === 0) onProgress(i, max);
  }
  await doc.destroy();
  return out;
}

// ── Vue principale ──
export async function viewLibrary(c) {
  ctx = c;
  render();
}

function docs() {
  const idx = ctx.semIndex();
  const get = (e, p) => e.props.get(norm(p))?.values || [];
  return [...idx.values()].filter((e) => get(e, 'Catégorie').some((v) => norm(v) === norm(DOC_CAT))).map((e) => {
    const page = ctx.state.pages.find((p) => p.slug === e.slug) || {};
    return { slug: e.slug, title: e.title, type: get(e, 'Type')[0] || '', ref: get(e, 'Référence')[0] || '', edition: get(e, 'Édition')[0] || '',
      diffusion: get(e, 'Diffusion')[0] || '', format: get(e, 'Format')[0] || '', size: get(e, 'Taille')[0] || '', url: get(e, 'Fichier')[0] || '',
      updated_at: page.updated_at, owner: page.owner };
  });
}

function render() {
  const { esc } = ctx;
  const all = docs();
  const distinct = (k) => [...new Set(all.map((d) => d[k]).filter(Boolean))].sort((a, b) => a.localeCompare(b, 'fr'));
  const q = norm(prefs.q).split(/\s+/).filter(Boolean);
  const list = all.filter((d) => (!prefs.type || d.type === prefs.type) && (!prefs.diffusion || d.diffusion === prefs.diffusion) && (!prefs.format || d.format === prefs.format)
    && (!q.length || q.every((t) => norm(`${d.title} ${d.type} ${d.ref} ${d.diffusion}`).includes(t))))
    .sort((a, b) => String(b.updated_at || '').localeCompare(String(a.updated_at || '')));
  const sel = (k, label) => `<label class="sv-f"><span>${label}</span><select data-bf="${k}"><option value="">Tous</option>${distinct(k).map((v) => `<option ${prefs[k] === v ? 'selected' : ''}>${esc(v)}</option>`).join('')}</select></label>`;
  const member = ctx.isMember();

  ctx.main().innerHTML = `
    <div class="bib">
      <div class="crumbs"><a href="#/">Accueil</a></div>
      <h1 class="page-title">Bibliothèque</h1>
      <p class="sp-lead">${all.length} document${all.length > 1 ? 's' : ''} de référence. Chaque document a sa fiche, qu'on peut compléter, relier à d'autres pages et retrouver par la recherche, texte des PDF compris.</p>
      ${member ? `<label class="bib-drop" id="bib-drop" tabindex="0">
        <input type="file" id="bib-files" multiple hidden>
        <strong>Déposer des documents</strong><span>Glissez des fichiers ici ou cliquez pour choisir · 25 Mo max par fichier${ctx.api.demo ? ' (2 Mo en démo)' : ''}</span>
        <em>Uniquement des documents publics ou NP : rien de classifié ni de Diffusion Restreinte.</em>
      </label>` : ''}
      <div class="sv-filters">
        <input id="bib-q" type="search" placeholder="Filtrer : titre, référence…" value="${esc(prefs.q)}">
        ${sel('type', 'Type')}${sel('diffusion', 'Diffusion')}${sel('format', 'Format')}
      </div>
      <div class="sv-count">${list.length} document${list.length > 1 ? 's' : ''}${list.length !== all.length ? ` sur ${all.length}` : ''} · recherche dans le contenu : barre du haut</div>
      ${list.length ? `<div class="scroll"><table class="sv-table bib-table">
        <thead><tr><th>Document</th><th>Type</th><th>Référence</th><th>Diffusion</th><th>Format</th><th>Ajouté</th><th></th></tr></thead>
        <tbody>${list.map((d) => `<tr data-slug="${d.slug}" tabindex="0">
          <td class="sv-title"><strong>${esc(d.title)}</strong>${d.edition ? `<div class="sv-det">Édition ${esc(d.edition)}</div>` : ''}</td>
          <td>${esc(d.type)}</td><td>${esc(d.ref)}</td><td>${d.diffusion ? `<span class="sv-chip">${esc(d.diffusion)}</span>` : '<span class="sv-chip de-attente">à préciser</span>'}</td>
          <td>${esc(d.format)}${d.size ? `<div class="sv-det">${esc(d.size)}</div>` : ''}</td>
          <td class="sv-ref">${ctx.ago(d.updated_at)}</td>
          <td>${d.url ? `<a class="btn btn-ghost bib-dl" href="${esc(d.url)}" download title="Télécharger">⬇</a>` : ''}</td></tr>`).join('')}</tbody></table></div>`
        : `<div class="empty">${all.length ? 'Aucun document ne correspond aux filtres.' : 'La bibliothèque est vide. Déposez un premier document de référence.'}</div>`}
    </div>`;

  let t;
  ctx.$('#bib-q').oninput = (e) => { clearTimeout(t); t = setTimeout(() => { prefs.q = e.target.value; savePrefs(); render(); ctx.$('#bib-q').focus(); ctx.$('#bib-q').setSelectionRange(99, 99); }, 200); };
  ctx.main().querySelectorAll('[data-bf]').forEach((s) => (s.onchange = () => { prefs[s.dataset.bf] = s.value; savePrefs(); render(); }));
  ctx.main().querySelectorAll('tr[data-slug]').forEach((tr) => {
    tr.onclick = (e) => { if (!e.target.closest('a')) location.hash = `#/p/${tr.dataset.slug}`; };
    tr.onkeydown = (e) => { if (e.key === 'Enter') location.hash = `#/p/${tr.dataset.slug}`; };
  });
  const drop = ctx.$('#bib-drop');
  if (drop) {
    const input = ctx.$('#bib-files');
    input.onchange = () => { if (input.files.length) openDeposit([...input.files]); };
    drop.ondragover = (e) => { e.preventDefault(); drop.classList.add('over'); };
    drop.ondragleave = () => drop.classList.remove('over');
    drop.ondrop = (e) => { e.preventDefault(); drop.classList.remove('over'); const f = [...e.dataTransfer.files]; if (f.length) openDeposit(f); };
    drop.onkeydown = (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); input.click(); } };
  }
}

// ── Dépôt : formulaire puis traitement fichier par fichier ──
function openDeposit(files) {
  const { esc, $ } = ctx;
  const known = docs();
  const types = [...new Set(['STANAG', 'Publication OTAN', 'Norme', 'Spécification', 'Documentation technique', 'Présentation', 'Rapport', ...known.map((d) => d.type)].filter(Boolean))];
  const rows = files.map((f) => ({ file: f, ...guess(f.name) }));
  const d = $('#dialog'); d.classList.remove('drawer'); d.classList.add('wide');
  d.innerHTML = `<form class="bib-form" method="dialog">
    <h3>Déposer ${files.length} document${files.length > 1 ? 's' : ''}</h3>
    <div class="scroll"><table class="bib-dep">
      <thead><tr><th>Fichier</th><th>Titre de la fiche</th><th>Type</th><th>Référence</th><th></th></tr></thead>
      <tbody>${rows.map((r, i) => `<tr data-i="${i}">
        <td class="sv-ref" title="${esc(r.file.name)}">${esc(r.file.name)}<br>${fmtSize(r.file.size)}</td>
        <td><input name="title" value="${esc(r.title)}" required></td>
        <td><input name="type" list="bib-types" value="${esc(r.type)}" placeholder="Type"></td>
        <td><input name="ref" value="${esc(r.ref)}" placeholder="—"></td>
        <td class="bib-st" data-st="${i}"></td></tr>`).join('')}</tbody></table></div>
    <datalist id="bib-types">${types.map((t) => `<option value="${esc(t)}">`).join('')}</datalist>
    <div class="sv-grid">
      <label class="field">Diffusion (obligatoire)<select name="diffusion" required><option value="">Choisir…</option>${DIFFUSIONS.map((v) => `<option>${esc(v)}</option>`).join('')}</select></label>
      <label class="field">Édition (facultatif, appliquée à chaque document)<input name="edition" placeholder="ex. 2, B, 2025"></label>
    </div>
    <label class="sv-check"><input type="checkbox" name="index" checked> Indexer le texte des PDF dans la recherche</label>
    <label class="sv-check bib-certify"><input type="checkbox" name="certify" required> Je confirme qu'aucun de ces documents n'est classifié ni en Diffusion Restreinte.</label>
    <div class="row"><button type="button" class="btn" data-x>Annuler</button><button type="submit" class="btn btn-primary" id="bib-go">Déposer</button></div>
  </form>`;
  d.showModal();
  d.onclose = () => d.classList.remove('wide');
  d.querySelector('[data-x]').onclick = () => d.close();
  const form = d.querySelector('form');
  form.onsubmit = async (e) => {
    e.preventDefault();
    if (!form.diffusion.value) return ctx.toast('Choisissez la diffusion', true);
    if (!form.certify.checked) return ctx.toast('Confirmez la diffusion des documents', true);
    form.querySelectorAll('input, select, button').forEach((el) => (el.disabled = true));
    const common = { diffusion: form.diffusion.value, edition: form.edition.value.trim(), index: form.index.checked };
    let ok = 0; let lastSlug = null;
    for (const [i, r] of rows.entries()) {
      const tr = form.querySelector(`tr[data-i="${i}"]`);
      const st = (m, cls = '') => { const c = form.querySelector(`[data-st="${i}"]`); c.textContent = m; c.className = `bib-st ${cls}`; };
      const title = tr.querySelector('[name=title]').value.trim() || r.title;
      try {
        st('Envoi…');
        const up = await ctx.api.upload(r.file);
        st('Fiche…');
        const body = fiche({ type: tr.querySelector('[name=type]').value.trim(), ref: tr.querySelector('[name=ref]').value.trim(), edition: common.edition,
          diffusion: common.diffusion, format: fmtOf(r.file.name), size: fmtSize(r.file.size), url: up.url });
        const page = await ctx.api.create({ title, body, space_id: DOC_SPACE, visibility: 'internal', tags: 'document', owner: ctx.state.me.email, note: `Dépôt de ${r.file.name}` });
        lastSlug = page.slug;
        if (common.index) {
          st('Lecture du texte…');
          const text = await extractText(r.file, (n, max) => st(`Lecture ${n}/${max}…`)).catch(() => '');
          if (text.trim()) { await ctx.api.fulltext(page.slug, text); st(`✓ texte indexé (${text.length < 1000 ? `${text.length} car.` : `${Math.round(text.length / 1000)} k car.`})`, 'ok'); }
          else st('✓ (pas de texte lisible)', 'ok');
        } else st('✓', 'ok');
        ok++;
      } catch (err) { st(err.message, 'ko'); }
    }
    await ctx.refreshIndex();
    ctx.toast(`${ok} document${ok > 1 ? 's' : ''} déposé${ok > 1 ? 's' : ''}`);
    const done = d.querySelector('#bib-go');
    done.disabled = false; done.textContent = 'Fermer'; done.type = 'button';
    done.onclick = () => { d.close(); if (ok === 1 && lastSlug) location.hash = `#/p/${lastSlug}`; else render(); };
  };
}

// Aperçu sur la fiche d'un document
export function previewHtml(url, format, esc) {
  if (!url || url.startsWith('data:') && url.length > 3e6) return '';
  const f = String(format).toUpperCase();
  if (f === 'PDF' && !url.startsWith('data:')) return `<details class="doc-preview" open><summary>Aperçu du document</summary><iframe src="${esc(url)}" title="Aperçu" loading="lazy"></iframe></details>`;
  if (['PNG', 'JPG', 'JPEG', 'GIF', 'WEBP', 'SVG'].includes(f)) return `<details class="doc-preview" open><summary>Aperçu</summary><img src="${esc(url)}" alt=""></details>`;
  return '';
}
