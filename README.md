# JFEXP Wiki

Wiki d'équipe JFEXP, hébergé sur Cloudflare (Workers + D1 + R2, protégé par Cloudflare Access).

## Ce que fait la v1

- **Espaces** (Général, Démarrage, ODIAN, Développement, Exercices & RETEX, Normes, Documentation), création d'espaces depuis l'interface
- **Édition Markdown** avec aperçu en direct, barre d'outils, glisser-déposer / coller d'images (stockées dans R2)
- **Modèles** : procédure, fiche outil, RETEX, décision technique, compte rendu
- **Liens wiki** `[[slug]]` ou `[[slug|libellé]]` (lien rouge = page à créer) et **pages qui renvoient ici**
- **Encadrés** `> [!NOTE]`, `> [!TIP]`, `> [!WARNING]`, `> [!TODO]`, cases à cocher `- [ ]`
- **Recherche plein texte** (D1 / FTS5, insensible aux accents), instantanée avec la touche `/`
- **Historique** de chaque page : différences entre versions, lecture, restauration ; détection des modifications concurrentes
- **Responsable** par page, **bandeau de marquage** (NP) et **visibilité** : Interne / Partenaire / Public
- **Couche sémantique** inspirée de Semantic MediaWiki : annotations `[[Propriété::valeur]]`, catégories `[[Catégorie:Nom]]`, requêtes `{{#ask: … }}` calculées en direct, encadré « Faits sur cette page », pages Catégories / Propriétés / Requête (mode d'emploi : page *Wiki sémantique* du wiki)
- **Bibliothèque** de documents de référence : dépôt de plusieurs fichiers à la fois (stockés dans R2), fiche sémantique créée pour chacun (type, référence, édition, diffusion, format, taille), tableau filtrable, aperçu des PDF, **texte des PDF indexé dans la recherche** (extrait dans le navigateur avec pdf.js 4.10 embarqué). Diffusion obligatoire et confirmation « ni classifié ni DR » à chaque dépôt
- **Suivi des développements et correctifs** (remplace le tableur) : liste filtrable et triable, tableau par statut avec glisser-déposer, fiche avec historique des modifications, éléments liés aux pages, « Quoi de neuf » sur l'accueil, **import d'un tableur .xlsx/.csv** (colonnes du RETEX reconnues), export CSV
- **Export JSON** complet (menu ⋯) pour sauvegarde ou copie sur réseau fermé
- Polices système et bibliothèques embarquées : aucune dépendance à un CDN externe
- **Mode démo** automatique quand l'API est absente (ouverture de `public/index.html` sans Worker)

## Import du tableur de suivi

Menu **Suivi → Importer un tableur**. Le fichier est lu dans le navigateur, puis envoyé au wiki. Correspondances appliquées :

| Colonne du tableur | Dans le wiki |
|---|---|
| REF | Réf. (conservée) |
| ATELIER | Atelier ; « FIX », « ODN5 FIX »… → type *Correctif* |
| OÙ ? | Cible (ODN4, ODN5…) ; KO → *Refusé*, OK → *Retenu*, STBY → *En attente* |
| QUI DIT ? | Qui dit |
| QUI FAIT ? | Qui fait ; P1/P2 → priorité ; un numéro → doublon de cette réf. |
| FAIT ? | coché → *Livré* |
| DOUBLE | coché → doublon (masqué par défaut) |
| FONCTION / COMMENTAIRES | Fonction / Commentaires |

Lecture des fichiers : bibliothèque SheetJS 0.18.5 embarquée (à n'utiliser qu'avec vos propres fichiers).

## Rôles

| Identité Cloudflare Access | Rôle | Droits |
|---|---|---|
| e-mail d'un domaine listé dans `INTERNAL_DOMAINS` | membre | lecture + écriture de l'ensemble |
| autre e-mail autorisé dans Access | partenaire | lecture des pages *Partenaire* et *Public* |
| aucune (routes `/docs` et `/api/public/*`) | public | lecture des pages *Public* (phase 2) |

## Déploiement (sans ligne de commande, ≈ 20 min)

La base de données s'initialise toute seule au premier lancement : tables, espaces et pages de démarrage.

1. **D1** : tableau de bord Cloudflare → *Stockage et bases de données* → **D1** → *Créer* → nom `jfexp-wiki`. Copier le **Database ID**.
2. **R2** : *Stockage et bases de données* → **R2** → *Créer un compartiment* → nom `jfexp-wiki-files`.
3. **GitHub** : créer le dépôt (ex. `JFEXP/jfexp_wiki`) et y déposer le contenu de ce dossier. Dans `wrangler.toml`, remplacer `REMPLACER_PAR_L_ID_D1` par le Database ID.
4. **Worker** : *Workers et Pages* → *Créer* → **Importer un dépôt** → choisir le dépôt → nom `jfexp-wiki` → *Déployer*. Chaque commit sur `main` redéploie ensuite le wiki.
5. **Accès** — *avant de diffuser l'adresse* : **Zero Trust** → *Access* → *Applications* → *Ajouter* → **Self-hosted** :
   - domaine : l'adresse du Worker (`jfexp-wiki.<votre-sous-domaine>.workers.dev`) ou un domaine à vous (`wiki.jfexp.fr`) ;
   - politique **Allow** : *Emails ending in* `@jfexp.fr` (plus tard, un groupe *Partenaires*) ;
   - connexion : code à usage unique par e-mail (par défaut), ou votre fournisseur d'identité.
6. Ouvrir l'adresse, se connecter : le wiki est prêt.

> Sans Cloudflare Access, l'API répond « Non authentifié » : rien n'est exposé par défaut.

### Variante en ligne de commande

```bash
npm install
npx wrangler login
npx wrangler d1 create jfexp-wiki          # recopier l'ID dans wrangler.toml
npx wrangler r2 bucket create jfexp-wiki-files
npm run deploy
```

## Mise à jour d'un wiki déjà déployé

Pousser la nouvelle version sur GitHub (ou `npm run deploy`). Les nouvelles tables sont créées automatiquement et les faits sémantiques recalculés si besoin. Les pages existantes ne sont jamais écrasées.

## Développement local

```bash
npm run db:init:local
npm run dev            # http://localhost:8787 — identité simulée par .dev.vars
```

## Phase 2 — documentation interactive publique

Déjà prévu dans le code :

- les pages marquées **Public** sont servies sur `/docs` en **mode lecture** (sans édition, sans pages internes) via `/api/public/*` ;
- pour l'ouvrir : dans Access, ajouter une politique **Bypass** sur les chemins `/docs*` et `/api/public/*` (ou servir la doc sur un sous-domaine dédié, ex. `docs.odian…`).

Pistes suivantes : mise en page « documentation » dédiée (sommaire, navigation précédent/suivant), composants interactifs (démos, schémas, vidéos), recherche en langage naturel (Vectorize + Workers AI).

## Structure

```
schema.sql             schéma D1 (espaces, pages, versions, index FTS)
seed.sql               contenu de démarrage (généré : npm run seed)
src/worker.js          API + fichiers R2 + rôles
public/                interface (HTML/CSS/JS sans build)
public/seed.js         contenu de démarrage (source)
public/vendor/         marked, DOMPurify, polices
```
