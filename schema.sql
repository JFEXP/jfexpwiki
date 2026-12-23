-- JFEXP Wiki — schéma D1
-- Visibilité : 'internal' (équipes JFEXP), 'partner' (partenaires), 'public' (documentation ouverte)

CREATE TABLE IF NOT EXISTS spaces (
  id          TEXT PRIMARY KEY,           -- ex. 'odian', 'onboarding'
  name        TEXT NOT NULL,
  description TEXT DEFAULT '',
  icon        TEXT DEFAULT '◆',
  position    INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS pages (
  slug        TEXT PRIMARY KEY,           -- ex. 'odian-forge-prise-en-main'
  space_id    TEXT NOT NULL REFERENCES spaces(id),
  title       TEXT NOT NULL,
  body        TEXT NOT NULL DEFAULT '',   -- Markdown
  tags        TEXT NOT NULL DEFAULT '',   -- séparés par des virgules
  visibility  TEXT NOT NULL DEFAULT 'internal' CHECK (visibility IN ('internal','partner','public')),
  marking     TEXT NOT NULL DEFAULT 'NP', -- marquage affiché en bandeau (NP uniquement sur cette plateforme)
  owner       TEXT NOT NULL DEFAULT '',
  version     INTEGER NOT NULL DEFAULT 1,
  created_at  TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at  TEXT NOT NULL DEFAULT (datetime('now')),
  updated_by  TEXT NOT NULL DEFAULT ''
);

CREATE INDEX IF NOT EXISTS idx_pages_space ON pages(space_id);
CREATE INDEX IF NOT EXISTS idx_pages_updated ON pages(updated_at);

CREATE TABLE IF NOT EXISTS page_versions (
  slug        TEXT NOT NULL,
  version     INTEGER NOT NULL,
  title       TEXT NOT NULL,
  body        TEXT NOT NULL,
  tags        TEXT NOT NULL DEFAULT '',
  updated_at  TEXT NOT NULL,
  updated_by  TEXT NOT NULL DEFAULT '',
  note        TEXT NOT NULL DEFAULT '',
  PRIMARY KEY (slug, version)
);

-- Recherche plein texte
CREATE VIRTUAL TABLE IF NOT EXISTS pages_fts USING fts5(
  slug UNINDEXED, title, body, tags,
  tokenize = 'unicode61 remove_diacritics 2'
);

-- ── Suivi des développements et correctifs ──
CREATE TABLE IF NOT EXISTS items (
  id           INTEGER PRIMARY KEY,               -- REF
  title        TEXT NOT NULL,                     -- FONCTION
  details      TEXT NOT NULL DEFAULT '',          -- COMMENTAIRES
  domain       TEXT NOT NULL DEFAULT '',          -- ATELIER : PLAN, WEAP, RENS…
  target       TEXT NOT NULL DEFAULT '',          -- cible : ODN5, ODN4, Patchbay…
  kind         TEXT NOT NULL DEFAULT 'evolution' CHECK (kind IN ('evolution','correctif')),
  decision     TEXT NOT NULL DEFAULT 'etude' CHECK (decision IN ('etude','retenu','attente','refuse')),
  status       TEXT NOT NULL DEFAULT 'a_faire' CHECK (status IN ('a_faire','en_cours','en_test','livre')),
  priority     TEXT NOT NULL DEFAULT '',          -- P1, P2, P3
  requester    TEXT NOT NULL DEFAULT '',          -- QUI DIT
  assignee     TEXT NOT NULL DEFAULT '',          -- QUI FAIT
  duplicate_of INTEGER,                           -- DOUBLE
  source       TEXT NOT NULL DEFAULT '',          -- ex. RETEX exercice, demande client
  page_slug    TEXT NOT NULL DEFAULT '',          -- page du wiki liée
  sensitive    INTEGER NOT NULL DEFAULT 0,        -- détail masqué par défaut
  delivered_at TEXT,
  created_at   TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at   TEXT NOT NULL DEFAULT (datetime('now')),
  updated_by   TEXT NOT NULL DEFAULT ''
);
CREATE INDEX IF NOT EXISTS idx_items_status ON items(status);
CREATE INDEX IF NOT EXISTS idx_items_page ON items(page_slug);

CREATE TABLE IF NOT EXISTS item_history (
  item_id  INTEGER NOT NULL,
  at       TEXT NOT NULL DEFAULT (datetime('now')),
  by       TEXT NOT NULL DEFAULT '',
  changes  TEXT NOT NULL              -- JSON { champ: [avant, après] }
);
CREATE INDEX IF NOT EXISTS idx_item_history ON item_history(item_id);

-- ── Couche sémantique : faits extraits des pages ([[Propriété::valeur]], [[Catégorie:X]]) ──
CREATE TABLE IF NOT EXISTS facts (
  slug   TEXT NOT NULL,
  prop   TEXT NOT NULL,
  value  TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_facts_slug ON facts(slug);
CREATE INDEX IF NOT EXISTS idx_facts_prop ON facts(prop, value);

-- ── Bibliothèque : texte extrait des documents déposés (indexé dans la recherche) ──
CREATE TABLE IF NOT EXISTS doc_text (
  slug  TEXT PRIMARY KEY,
  text  TEXT NOT NULL
);
