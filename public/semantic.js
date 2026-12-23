// JFEXP Wiki — couche sémantique, inspirée de Semantic MediaWiki.
// Partagée entre le Worker (extraction à l'enregistrement) et le navigateur (rendu, requêtes).
//
//   [[Propriété::valeur]]            annotation (affiche « valeur »)
//   [[Propriété::valeur|texte]]      annotation avec texte affiché différent
//   [[Catégorie:Nom]]                rattache la page à une catégorie (non affiché dans le texte)
//   {{#ask: [[Catégorie:X]] [[P::v]] |?P1 |?P2 |format=table |sort=P1 |order=desc |limit=20 }}

export const CAT_RE = /\[\[\s*(?:Catégorie|Categorie|Category)\s*:\s*([^\]|]+?)\s*\]\]/gi;
export const PROP_RE = /\[\[\s*([^[\]:|]+?)\s*::\s*([^\]|]+?)\s*(?:\|([^\]]*))?\]\]/g;
export const ASK_RE = /\{\{\s*#ask\s*:([\s\S]*?)\}\}/gi;
export const CAT_PROP = 'Catégorie';

export const norm = (s) => String(s ?? '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/\s+/g, ' ').trim();
export const propName = (p) => { const t = String(p).trim().replace(/\s+/g, ' '); return t.charAt(0).toUpperCase() + t.slice(1); };

// Retire le code et les requêtes : on n'en extrait pas de faits
export function stripNonContent(md) {
  return String(md || '')
    .replace(/^(```|~~~)[\s\S]*?^\1\s*$/gm, '')
    .replace(/`[^`\n]*`/g, '')
    .replace(ASK_RE, '');
}

// Plusieurs valeurs séparées par « ; » (sauf adresses et données de fichier)
export const splitValues = (v) => /^\s*(data:|https?:|\/files\/)/.test(v) ? [v.trim()] : v.split(';').map((x) => x.trim()).filter(Boolean);

export function extractFacts(md) {
  const src = stripNonContent(md);
  const out = []; const seen = new Set();
  const add = (prop, value) => {
    const k = `${norm(prop)}\u0000${norm(value)}`;
    if (!value || seen.has(k)) return; seen.add(k); out.push({ prop, value });
  };
  for (const m of src.matchAll(CAT_RE)) add(CAT_PROP, m[1].trim());
  for (const m of src.matchAll(PROP_RE)) for (const v of splitValues(m[2])) add(propName(m[1]), v);
  return out;
}

// ── Requêtes ──
function splitTop(s) {               // découpe sur « | » hors [[ ]]
  const parts = []; let depth = 0, cur = '';
  for (let i = 0; i < s.length; i++) {
    if (s.startsWith('[[', i)) { depth++; cur += '[['; i++; continue; }
    if (s.startsWith(']]', i)) { depth = Math.max(0, depth - 1); cur += ']]'; i++; continue; }
    if (s[i] === '|' && depth === 0) { parts.push(cur); cur = ''; continue; }
    cur += s[i];
  }
  parts.push(cur);
  return parts.map((p) => p.trim()).filter(Boolean);
}

export function parseAsk(text) {
  const parts = splitTop(text);
  const q = { conds: [], printouts: [], format: 'table', sort: '', order: 'asc', limit: 100, mainlabel: 'Page' };
  const condSrc = parts.shift() || '';
  for (const m of condSrc.matchAll(/\[\[([\s\S]*?)\]\]/g)) {
    const c = m[1].trim();
    const cat = c.match(/^(?:Catégorie|Categorie|Category)\s*:\s*(.+)$/i);
    if (cat) q.conds.push({ prop: CAT_PROP, values: cat[1].split('||').map((v) => v.trim()) });
    else if (c.includes('::')) { const [p, v] = c.split('::'); q.conds.push({ prop: propName(p), values: v.split('||').map((x) => x.trim()) }); }
  }
  for (const p of parts) {
    if (p.startsWith('?')) { const [prop, label] = p.slice(1).split('='); q.printouts.push({ prop: propName(prop), label: (label || prop).trim() }); continue; }
    const [k, ...rest] = p.split('='); const v = rest.join('=').trim(); const key = norm(k);
    if (key === 'format') q.format = norm(v);
    else if (key === 'sort') q.sort = propName(v);
    else if (key === 'order') q.order = norm(v).startsWith('desc') ? 'desc' : 'asc';
    else if (key === 'limit') q.limit = Math.max(1, Math.min(500, parseInt(v, 10) || 100));
    else if (key === 'mainlabel') q.mainlabel = v;
  }
  return q;
}

function matches(values, pattern) {
  const p = pattern.trim();
  if (p === '+' || p === '') return values.length > 0;
  if (p.startsWith('!')) return !values.some((v) => norm(v) === norm(p.slice(1)));
  if (p.startsWith('~')) { const re = new RegExp('^' + norm(p.slice(1)).replace(/[.+?^${}()|[\]\\]/g, '\\$&').replace(/\*/g, '.*') + '$'); return values.some((v) => re.test(norm(v))); }
  const cmp = p.match(/^(>=|<=|>|<)\s*(.+)$/);
  if (cmp) {
    const n = (x) => { const f = parseFloat(String(x).replace(',', '.')); return isNaN(f) ? x : f; };
    const ref = n(cmp[2]);
    return values.some((v) => { const a = n(v); const r = typeof a === 'number' && typeof ref === 'number' ? a - ref : String(norm(a)).localeCompare(norm(ref), 'fr', { numeric: true });
      return cmp[1] === '>' ? r > 0 : cmp[1] === '<' ? r < 0 : cmp[1] === '>=' ? r >= 0 : r <= 0; });
  }
  return values.some((v) => norm(v) === norm(p));
}

// index : Map(slug → { title, props: Map(nom normalisé → { name, values[] }) })
export function buildIndex(pages, facts, builtins = () => ({})) {
  const idx = new Map();
  for (const p of pages) {
    const props = new Map();
    const add = (name, v) => { const k = norm(name); if (!props.has(k)) props.set(k, { name, values: [] }); if (v !== '' && v != null) props.get(k).values.push(String(v)); };
    for (const [name, vals] of Object.entries(builtins(p))) [].concat(vals).forEach((v) => add(name, v));
    idx.set(p.slug, { slug: p.slug, title: p.title, props, add });
  }
  for (const f of facts) idx.get(f.slug)?.add(f.prop, f.value);
  return idx;
}

export function runAsk(q, idx) {
  let rows = [...idx.values()].filter((e) => q.conds.every((c) => c.values.some((pat) => matches(e.props.get(norm(c.prop))?.values || [], pat))));
  const key = q.sort ? norm(q.sort) : null;
  rows.sort((a, b) => {
    const va = key ? (a.props.get(key)?.values[0] ?? '') : a.title;
    const vb = key ? (b.props.get(key)?.values[0] ?? '') : b.title;
    return String(va).localeCompare(String(vb), 'fr', { numeric: true, sensitivity: 'base' }) * (q.order === 'desc' ? -1 : 1);
  });
  const total = rows.length;
  rows = rows.slice(0, q.limit);
  return { total, rows };
}
