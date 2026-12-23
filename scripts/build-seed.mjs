// Génère seed.sql à partir de public/seed.js
import { writeFileSync } from 'node:fs';
import { SEED_SPACES, SEED_PAGES } from '../public/seed.js';
import { extractFacts } from '../public/semantic.js';

const q = (v) => `'${String(v).replace(/'/g, "''")}'`;
const lines = ['-- Généré par scripts/build-seed.mjs — contenu de démarrage'];

for (const s of SEED_SPACES) {
  lines.push(`INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES (${q(s.id)}, ${q(s.name)}, ${q(s.description)}, ${q(s.icon)}, ${s.position});`);
}
for (const p of SEED_PAGES) {
  lines.push(`INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES (${q(p.slug)}, ${q(p.space_id)}, ${q(p.title)}, ${q(p.body)}, ${q(p.tags)}, ${q(p.visibility)}, ${q(p.owner)}, 1, ${q(p.owner)});`);
  lines.push(`INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES (${q(p.slug)}, 1, ${q(p.title)}, ${q(p.body)}, ${q(p.tags)}, datetime('now'), ${q(p.owner)}, 'Création');`);
  // Index et faits : uniquement si la page n'a pas été modifiée depuis le contenu de démarrage
  const same = `EXISTS (SELECT 1 FROM pages WHERE slug = ${q(p.slug)} AND body = ${q(p.body)})`;
  lines.push(`DELETE FROM pages_fts WHERE slug = ${q(p.slug)} AND ${same};`);
  lines.push(`INSERT INTO pages_fts (slug, title, body, tags) SELECT ${q(p.slug)}, ${q(p.title)}, ${q(p.body)}, ${q(p.tags)} WHERE ${same};`);
  lines.push(`DELETE FROM facts WHERE slug = ${q(p.slug)} AND ${same};`);
  for (const f of extractFacts(p.body)) lines.push(`INSERT INTO facts (slug, prop, value) SELECT ${q(p.slug)}, ${q(f.prop)}, ${q(f.value)} WHERE ${same};`);
}
writeFileSync(new URL('../seed.sql', import.meta.url), lines.join('\n') + '\n');
console.log(`seed.sql : ${SEED_SPACES.length} espaces, ${SEED_PAGES.length} pages`);
