-- Généré par scripts/build-seed.mjs — contenu de démarrage
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('general', 'Général', 'Accueil, règles de contribution, vie de l''équipe', '◆', 1);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('demarrage', 'Démarrage', 'Onboarding des nouveaux arrivants et stagiaires', '▲', 2);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('odian', 'ODIAN', 'Produits, architecture, prise en main', '◉', 3);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('dev', 'Développement', 'Pratiques, outillage, déploiement, réseau fermé', '⌘', 4);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('exercices', 'Exercices & RETEX', 'Préparation et retours d''expérience', '◎', 5);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('normes', 'Normes & standards', 'STANAG, FMN, symbologie, ontologie', '≡', 6);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('docs', 'Documentation', 'Pages destinées aux partenaires et au public', '◇', 7);
INSERT OR IGNORE INTO spaces (id, name, description, icon, position) VALUES ('bibliotheque', 'Bibliothèque', 'Fiches des documents de référence déposés', '▥', 8);
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('bienvenue', 'general', 'Bienvenue sur le wiki JFEXP', 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
', 'accueil', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('bienvenue', 1, 'Bienvenue sur le wiki JFEXP', 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
', 'accueil', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'bienvenue' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'bienvenue' AND body = 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'bienvenue', 'Bienvenue sur le wiki JFEXP', 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
', 'accueil' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'bienvenue' AND body = 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
');
DELETE FROM facts WHERE slug = 'bienvenue' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'bienvenue' AND body = 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
');
INSERT INTO facts (slug, prop, value) SELECT 'bienvenue', 'Catégorie', 'Accueil' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'bienvenue' AND body = 'Ce wiki est **l''espace de connaissance partagé** des équipes JFEXP — Béthune et Amsterdam.

L''objectif est simple : ce que l''un sait, l''autre peut le retrouver.

## Par où commencer

- Nouveau dans l''équipe ? Suivez [[onboarding-stagiaire]].
- Règles d''usage des outils : [[charte-informatique]].
- Avant d''écrire votre première page : [[charte-de-contribution]].
- Vue d''ensemble des produits : [[odian-panorama]].
- Qui sommes-nous : [[jfexp-simulation]], [[odian]], [[odian-next]].
- Un sigle inconnu ? [[glossaire]].
- Décrire et interroger le wiki : [[wiki-semantique]].

## Écrire une page

1. Bouton **+ Nouvelle page** (ou touche `N`).
2. Choisissez un modèle : procédure, fiche outil, RETEX, décision technique…
3. Rédigez en Markdown. Pour lier une page : `[[slug-de-la-page]]`.
4. Enregistrez — chaque modification est versionnée.

> [!NOTE]
> Recherche rapide : touche `/` depuis n''importe quelle page.

[[Catégorie:Accueil]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('charte-de-contribution', 'general', 'Charte de contribution', '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
', 'règles, sécurité', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('charte-de-contribution', 1, 'Charte de contribution', '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
', 'règles, sécurité', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'charte-de-contribution' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-de-contribution' AND body = '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'charte-de-contribution', 'Charte de contribution', '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
', 'règles, sécurité' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-de-contribution' AND body = '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
');
DELETE FROM facts WHERE slug = 'charte-de-contribution' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-de-contribution' AND body = '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
');
INSERT INTO facts (slug, prop, value) SELECT 'charte-de-contribution', 'Catégorie', 'Règles' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-de-contribution' AND body = '## Règle n°1 — Marquage

> [!WARNING]
> Ce wiki est hébergé sur un cloud public. **Aucune information classifiée ni Diffusion Restreinte** ne doit y figurer. En cas de doute : on n''écrit pas, on demande.

## Règle n°2 — Une page, un responsable

Chaque page a un **responsable** (champ *Responsable*). Il veille à ce qu''elle reste juste et à jour.

## Règle n°3 — Court, utile, daté

- Une page répond à **une** question.
- Le titre dit ce qu''on y trouve.
- On préfère une page imparfaite publiée à une page parfaite jamais écrite.

## Règle n°4 — On relie

Une page isolée est une page perdue. Liez-la à au moins une autre avec `[[slug]]`.

## Suivi des développements

Le module **Suivi** remplace le tableur de suivi : une ligne = une évolution ou un correctif.

- Les **correctifs de sécurité** n''y figurent pas : le détail d''une faille renseigne aussi un attaquant.
- Rien sur la **production en environnement clos**.
- En cas de doute, cochez **Élément sensible** : les commentaires sont masqués dans les listes.

## Visibilité

| Niveau | Qui voit | Usage |
|---|---|---|
| Interne | Équipes JFEXP | Par défaut |
| Partenaire | Partenaires authentifiés | Documentation partagée |
| Public | Accès ouvert (phase 2) | Documentation produit |

[[Catégorie:Règles]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('onboarding-stagiaire', 'demarrage', 'Onboarding — première semaine', '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
', 'onboarding, stagiaires', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('onboarding-stagiaire', 1, 'Onboarding — première semaine', '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
', 'onboarding, stagiaires', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'onboarding-stagiaire' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'onboarding-stagiaire' AND body = '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'onboarding-stagiaire', 'Onboarding — première semaine', '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
', 'onboarding, stagiaires' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'onboarding-stagiaire' AND body = '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
');
DELETE FROM facts WHERE slug = 'onboarding-stagiaire' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'onboarding-stagiaire' AND body = '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
');
INSERT INTO facts (slug, prop, value) SELECT 'onboarding-stagiaire', 'Catégorie', 'Onboarding' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'onboarding-stagiaire' AND body = '## Jour 1

- [ ] Récupérer ses accès (messagerie, dépôts, wiki)
- [ ] Lire et signer la [[charte-informatique]]
- [ ] Découvrir l''[[organigramme]]
- [ ] Lire [[charte-de-contribution]] (règles du wiki)
- [ ] Découvrir la société : [[jfexp-simulation]], [[odian]], [[odian-next]]
- [ ] Parcourir [[odian-panorama]]
- [ ] Rencontrer son référent

## Jours 2 à 3

- [ ] Installer l''environnement de développement → voir [[dev-environnement]]
- [ ] Lancer un démonstrateur ODIAN en local
- [ ] Lire le [[glossaire]]

## Fin de semaine

- [ ] Écrire **sa première page** sur le wiki (ce qu''on a appris, ce qui manquait ici)
- [ ] Point avec le référent

> [!TIP]
> Ce qui vous a manqué cette semaine manquera au prochain arrivant : complétez cette page.

[[Catégorie:Onboarding]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-panorama', 'odian', 'ODIAN — panorama des produits', '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
', 'odian, produits', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-panorama', 1, 'ODIAN — panorama des produits', '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
', 'odian, produits', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-panorama' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-panorama' AND body = '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-panorama', 'ODIAN — panorama des produits', '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
', 'odian, produits' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-panorama' AND body = '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-panorama' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-panorama' AND body = '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-panorama', 'Catégorie', 'ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-panorama' AND body = '> **Make complexity visible.**

## Les briques

Cette liste est **générée automatiquement** à partir des fiches : chaque page de la catégorie *Brique ODIAN* y apparaît avec ses propriétés.

{{#ask: [[Catégorie:Brique ODIAN]]
|?Rôle
|?Nature
|?Dépôt
|sort=Nature
}}

## Socle

- Ontologie : MIM, CXCSRM, correspondance APP-6 / MIL → [[glossaire]]
- Sécurité centrée sur la donnée : DCS niveaux 1 et 2 (STANAG 4774 / 4778)
- Interopérabilité : autodiagnostic FMN

> [!TIP]
> Nouvelle brique ? Créez sa fiche avec le modèle « Fiche outil », ajoutez `[[Catégorie:Brique ODIAN]]` : elle apparaît ici automatiquement.

[[Catégorie:ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('dev-environnement', 'dev', 'Environnement de développement', '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
', 'dev, outillage', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('dev-environnement', 1, 'Environnement de développement', '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
', 'dev, outillage', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'dev-environnement' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'dev-environnement' AND body = '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'dev-environnement', 'Environnement de développement', '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
', 'dev, outillage' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'dev-environnement' AND body = '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
');
DELETE FROM facts WHERE slug = 'dev-environnement' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'dev-environnement' AND body = '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
');
INSERT INTO facts (slug, prop, value) SELECT 'dev-environnement', 'Catégorie', 'Procédure' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'dev-environnement' AND body = '## Prérequis

- Node.js (version LTS)
- Git + accès aux dépôts JFEXP
- Compte Cloudflare (pour les projets déployés sur Workers / Pages)

## Déployer sur Cloudflare

```bash
npm install
npx wrangler login
npx wrangler deploy
```

## Réseau fermé

Les postes en réseau fermé n''accèdent pas à ce wiki. Un **export JSON** est disponible (menu ⋯ → Exporter) pour en emporter une copie.

> [!TODO]
> Compléter avec les conventions de code et de nommage des dépôts.

[[Catégorie:Procédure]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('modele-retex', 'exercices', 'RETEX — modèle de retour d''expérience', '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
', 'retex, modèle', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('modele-retex', 1, 'RETEX — modèle de retour d''expérience', '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
', 'retex, modèle', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'modele-retex' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'modele-retex' AND body = '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'modele-retex', 'RETEX — modèle de retour d''expérience', '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
', 'retex, modèle' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'modele-retex' AND body = '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
');
DELETE FROM facts WHERE slug = 'modele-retex' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'modele-retex' AND body = '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
');
INSERT INTO facts (slug, prop, value) SELECT 'modele-retex', 'Catégorie', 'Modèle' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'modele-retex' AND body = '## Contexte

- **Exercice :** …
- **Dates / lieu :** …
- **Équipe JFEXP présente :** …
- **Briques ODIAN mobilisées :** …

## Ce qui a bien fonctionné

- …

## Ce qui a coincé

- …

## Actions

| Action | Responsable | Échéance |
|---|---|---|
| … | … | … |

> [!WARNING]
> Rédiger au niveau NP uniquement. Les éléments sensibles restent dans les canaux prévus.

[[Catégorie:Modèle]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('glossaire', 'normes', 'Glossaire', '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
', 'glossaire, normes', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('glossaire', 1, 'Glossaire', '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
', 'glossaire, normes', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'glossaire' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'glossaire' AND body = '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'glossaire', 'Glossaire', '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
', 'glossaire, normes' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'glossaire' AND body = '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
');
DELETE FROM facts WHERE slug = 'glossaire' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'glossaire' AND body = '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
');
INSERT INTO facts (slug, prop, value) SELECT 'glossaire', 'Catégorie', 'Référence' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'glossaire' AND body = '| Terme | Définition |
|---|---|
| **2FA** | Authentification à deux facteurs — mot de passe + second élément (clé, code) |
| **APP-6** | Symbologie militaire interarmées OTAN |
| **CEO** | Chief Executive Officer — direction générale de l''entreprise |
| **CFO** | Chief Financial Officer — direction administrative et financière |
| **COO** | Chief Operating Officer — direction des opérations |
| **COP** | Common Operational Picture — situation opérationnelle commune |
| **CXCSRM** | Common Cross-Community of Interest Semantic Reference Model (OTAN) |
| **DCS** | Data Centric Security — la protection suit la donnée |
| **DG** | Directeur général / direction générale |
| **FMN** | Federated Mission Networking |
| **FIDO2** | Standard d''authentification par clé physique, sans mot de passe partagé |
| **MIM** | Modèle d''information du Multilateral Interoperability Programme |
| **NVG** | NATO Vector Graphics — format de calques |
| **RGPD** | Règlement général sur la protection des données (UE) |
| **SAPIENT** | Standard d''interface pour capteurs autonomes |
| **STANAG 4774 / 4778** | Étiquettes de confidentialité / liaison des métadonnées |
| **VPN** | Réseau privé virtuel — tunnel chiffré vers les systèmes internes |
| **ZT** | Zero Trust — aucune confiance implicite, chaque accès est vérifié |

> [!TIP]
> Il manque un sigle ? Ajoutez-le — par ordre alphabétique.

[[Catégorie:Référence]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('decouvrir-odian', 'docs', 'Découvrir ODIAN', '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
', 'odian, documentation', 'public', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('decouvrir-odian', 1, 'Découvrir ODIAN', '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
', 'odian, documentation', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'decouvrir-odian' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'decouvrir-odian' AND body = '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'decouvrir-odian', 'Découvrir ODIAN', '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
', 'odian, documentation' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'decouvrir-odian' AND body = '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
');
DELETE FROM facts WHERE slug = 'decouvrir-odian' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'decouvrir-odian' AND body = '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
');
INSERT INTO facts (slug, prop, value) SELECT 'decouvrir-odian', 'Catégorie', 'Documentation' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'decouvrir-odian' AND body = '> **Make complexity visible.**

ODIAN est une solution conçue par JFEXP pour rendre lisible une situation complexe, à partir de sources de données hétérogènes.

## Trois approches

### Multi
Multi utilisateurs, multi domaines, multi champs.

### Data
La masse, l''ontologie, les algorithmes.

### Outils
Une trentaine d''outils-métiers.

> [!NOTE]
> Exemple de page **publique** : en phase 2, ce type de page sera consultable hors de l''équipe, en mode documentation interactive.

[[Catégorie:Documentation]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('charte-informatique', 'demarrage', 'Charte informatique', '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
', 'charte, sécurité, onboarding', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('charte-informatique', 1, 'Charte informatique', '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
', 'charte, sécurité, onboarding', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'charte-informatique' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-informatique' AND body = '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'charte-informatique', 'Charte informatique', '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
', 'charte, sécurité, onboarding' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-informatique' AND body = '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
');
DELETE FROM facts WHERE slug = 'charte-informatique' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-informatique' AND body = '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
');
INSERT INTO facts (slug, prop, value) SELECT 'charte-informatique', 'Catégorie', 'Règles' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-informatique' AND body = '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
');
INSERT INTO facts (slug, prop, value) SELECT 'charte-informatique', 'Catégorie', 'Onboarding' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'charte-informatique' AND body = '> [!IMPORTANT]
> **Projet de version 2.0 à valider par la direction.** Elle reprend la version 1.1 du 1er janvier 2025. Diffusion **interne uniquement**.

Bienvenue chez **Jet Fighter Experience** ! Nos outils numériques sont au cœur de notre travail : ils nous permettent de collaborer, de concevoir des solutions de qualité et de tenir nos engagements envers nos clients. Cette charte fixe les règles pour les utiliser en sécurité. Lisez-la attentivement et gardez-la comme référence au quotidien.

*Jean-François SCHMITT, Responsable Marchés Défense · Calvin SAUVAGE, Responsable d''exploitation*

## L''essentiel en 10 règles

1. **Usage professionnel** des outils de l''entreprise. **Aucun téléphone personnel** dans les locaux.
2. **Logiciels autorisés uniquement.** Aucune installation ni modification de configuration sans accord.
3. **Mots de passe** longs et uniques, rangés dans **Proton Pass**. Double authentification par **clé FIDO2**.
4. **Accès à distance** : uniquement par **Proton VPN**.
5. **ESET** actif en permanence. **Mises à jour** de sécurité appliquées sans délai.
6. **Session verrouillée** dès que vous quittez votre poste.
7. **Aucune information sensible** par un canal non sécurisé.
8. **IA** : jamais de donnée confidentielle, anonymisation systématique.
9. **Git** : aucun secret dans un dépôt, relecture par un pair avant chaque fusion.
10. **Besoin d''en connaître** : accès limité à votre mission. **Tout incident est signalé immédiatement.**

## Qui contacter

| Besoin | Contact |
|---|---|
| Support technique (matériel, logiciels, accès), 7j/7, 24h/24 | tech@jfexp.fr · 03 21 77 00 75 |
| Incident de sécurité : **signalement immédiat** | Officier de sécurité : jfs@jfexp.fr · Responsable sécurité informatique : jc@jfexp.fr |
| Suggestions et retours d''expérience | tech@jfexp.fr |

## 1. Cadre de la charte

### 1.1 Objectifs

- Définir les règles d''utilisation des ressources informatiques de l''entreprise.
- Garantir la sécurité des données et des systèmes.
- Prévenir les usages inappropriés ou risqués.
- Sensibiliser chacun à ses responsabilités en matière de sécurité et d''éthique numérique.

### 1.2 Personnes concernées

Toute personne qui utilise les ressources informatiques de l''entreprise ou y accède, même temporairement : salariés, stagiaires, alternants, prestataires externes.

### 1.3 Ressources couvertes

- Équipements : postes de travail, serveurs, périphériques, appareils mobiles.
- Réseaux internes et accès à Internet.
- Logiciels, plateformes et applications professionnelles, dont ce wiki.
- Données professionnelles et informations sensibles.

### 1.4 Acceptation, mises à jour et diffusion

- L''accès aux ressources informatiques est **conditionné à l''acceptation** de la charte (signature électronique ou autre moyen approuvé par la direction, voir la section *Acceptation*).
- La charte entre en vigueur dès sa diffusion. L''entreprise peut la faire évoluer pour suivre les changements technologiques, légaux ou organisationnels. Chaque mise à jour est communiquée et doit être acceptée.
- La charte est un **document interne**. Sa version de référence est cette page. Elle ne doit pas être diffusée hors de l''entreprise.

## 2. Principes généraux

### 2.1 Responsabilités de chacun

- Utiliser les outils mis à disposition à des fins professionnelles, sauf autorisation explicite.
- Ne pas introduire ni utiliser de téléphone personnel dans les locaux, pour garantir la confidentialité et la sécurité des données.
- Signaler immédiatement tout incident, anomalie ou soupçon de problème de sécurité (voir *Qui contacter*).

### 2.2 Confidentialité et protection des données

- Protéger les données sensibles, confidentielles ou personnelles de l''entreprise, de ses clients et de ses partenaires.
- Ne pas les divulguer, les partager ni les utiliser en dehors des usages autorisés.
- Respecter la législation en vigueur, notamment le RGPD.

> [!WARNING]
> Les informations relevant de la **protection du secret de la défense nationale** suivent exclusivement les procédures et moyens dédiés. Elles n''ont jamais leur place sur les outils couverts par cette charte, ce wiki compris.

## 3. Postes de travail, réseaux et communications

### 3.1 Postes de travail

- Prendre soin du matériel et l''utiliser dans un cadre professionnel.
- Utiliser uniquement les logiciels autorisés par l''entreprise.
- Ne modifier aucune configuration (installation, paramètres…) sans autorisation préalable.
- Verrouiller sa session dès qu''on s''éloigne de son poste.

### 3.2 Réseaux et accès à Internet

- Internet est réservé à un usage professionnel. Les sites sans lien avec le travail (réseaux sociaux, jeux…) sont interdits pendant les heures de travail, sauf dérogation.
- L''accès à distance aux systèmes internes se fait **uniquement par Proton VPN**, selon les consignes de sécurité de l''entreprise.

### 3.3 Messagerie et communication électronique

- N''envoyer, recevoir ni diffuser aucun contenu illégal, offensant ou inapproprié.
- Ne transmettre aucune information sensible par un moyen non sécurisé : messagerie non chiffrée, réseau non protégé…
- Vérifier les destinataires avant chaque envoi.

## 4. Protection des données

### 4.1 Accès et partage

- Ne partager ni utiliser aucune donnée sensible sans autorisation.
- Veiller à ce que les informations sensibles, y compris celles des clients et partenaires, restent accessibles aux seules personnes autorisées.
- Limiter l''accès aux données au strict nécessaire (voir chapitre 11, *Besoin d''en connaître*).

### 4.2 Sauvegarde et récupération

- Appliquer les procédures de sauvegarde de l''entreprise.
- Enregistrer les données professionnelles sur les supports prévus à cet effet.
- Signaler immédiatement toute perte de données afin de lancer la récupération.

### 4.3 Mots de passe et authentification

- Des mots de passe **complexes, longs et uniques** pour chaque compte.
- **Tous** stockés dans **Proton Pass**.
- Jamais partagés, même avec un collègue, et jamais notés sur un support non sécurisé.
- Renouvelés selon les recommandations de l''entreprise.
- **Double authentification (2FA) par clé FIDO2** activée partout où c''est possible.

## 5. Cybersécurité

### 5.1 Prévention

- Rester vigilant face à l''hameçonnage (*phishing*), aux rançongiciels et aux logiciels malveillants.
- N''ouvrir aucune pièce jointe et ne cliquer sur aucun lien d''origine inconnue ou suspecte.
- Respecter les procédures de sécurité de l''entreprise.

### 5.2 Antivirus et mises à jour

- **ESET** est installé sur chaque poste. Il doit rester activé et fonctionnel en permanence, et aucune alerte ne doit être ignorée.
- Ne jamais désactiver ESET ni modifier ses paramètres sans l''accord du responsable sécurité informatique.
- Appliquer **sans délai** les mises à jour de sécurité (système, applications, logiciels), y compris sur les appareils portables et mobiles.

### 5.3 En cas d''incident

1. **Signaler immédiatement**, même un incident mineur (voir *Qui contacter*).
2. Suivre les instructions de l''équipe technique pour isoler, analyser et résoudre.
3. Participer à l''analyse post-incident pour éviter qu''il se reproduise.

## 6. Logiciels et propriété intellectuelle

### 6.1 Logiciels développés en interne

- Respecter les procédures de test, de validation et de mise en production pour prévenir les défaillances et les pertes de données.
- Assurer une gestion rigoureuse des versions (voir chapitre 7, *Git*).

### 6.2 Droits sur les travaux réalisés

- Les logiciels, outils et projets développés pendant le temps de travail ou avec les ressources de l''entreprise sont sa **propriété exclusive**.
- Aucune copie, redistribution ni utilisation personnelle sans autorisation préalable.

### 6.3 Licences de logiciels tiers

- Respecter les termes de licence de chaque logiciel, propriétaire ou open source.
- Consulter le responsable informatique avant d''installer ou de télécharger un logiciel non fourni par l''entreprise.

### 6.4 Open source

- Les projets open source menés dans le cadre professionnel restent la propriété de l''entreprise, sauf accord contraire.
- Toute contribution, interne ou externe, est **validée au préalable par la direction**.
- Une contribution ne doit compromettre ni la confidentialité ni la propriété intellectuelle de l''entreprise.

## 7. Bonnes pratiques Git

### 7.1 Règles générales

- Un compte GitHub ou GitLab lié à son **adresse professionnelle**.
- Des dépôts hébergés uniquement sur les serveurs approuvés par l''entreprise.
- **Tout** le code source versionné avec Git.
- Des branches principales (*main*/*master*) toujours stables et fonctionnelles.

### 7.2 Branches, revue et fusion

- Une branche par fonctionnalité ou correctif, au nom descriptif : *feature/nom-fonctionnalite*, *fix/nom-du-bug*.
- Avant chaque fusion dans *main*, une demande de fusion (*pull/merge request*) **approuvée par au moins un autre développeur**, avec une description claire : but, tests effectués, limites éventuelles.
- Les vérifications automatiques (tests CI/CD) passent avant la fusion. L''historique reste lisible (*merge* ou *squash* selon la règle de l''équipe).

### 7.3 Commits

- Des messages clairs, concis et descriptifs.
- Des commits atomiques : une tâche par commit.

### 7.4 Secrets et confidentialité

- **Jamais** de clés API, mots de passe, certificats ni informations confidentielles dans un dépôt.
- Utiliser des outils de détection (git-secrets, contrôles CI).
- En cas de fuite accidentelle : **signalement immédiat** au responsable technique, puis révocation du secret exposé.

### 7.5 Formation

Chaque nouvel arrivant suit une formation aux méthodes de travail Git de l''entreprise.

## 8. Outils d''intelligence artificielle

L''usage des outils d''IA (assistants, générateurs de code…) est autorisé dans les conditions suivantes.

### 8.1 Données interdites

Il est **strictement interdit** de soumettre à un outil d''IA des informations sensibles ou confidentielles concernant l''entreprise, ses clients, ses partenaires ou ses projets : données personnelles, informations financières, secrets commerciaux, code source non anonymisé.

### 8.2 Anonymisation obligatoire

Avant chaque requête :

- remplacer les noms, identifiants et adresses par des termes génériques ou des pseudonymes ;
- adapter les extraits de code pour qu''ils ne reflètent pas directement les systèmes ou produits en développement.

### 8.3 Finalité

- Usage limité aux besoins professionnels de développement et de conception.
- Requêtes sans lien avec le travail ou au contenu inapproprié interdites.

### 8.4 Responsabilité

Chacun est responsable des données qu''il soumet et de l''usage qu''il fait des réponses obtenues. En cas de doute : demander au responsable sécurité informatique ou au référent technique.

### 8.5 Suivi des usages

La direction peut contrôler les usages de l''IA pour vérifier le respect de ces règles, dans le cadre du droit applicable et après information des collaborateurs.

## 9. Comportements interdits

- **Usage personnel régulier** des équipements : sites non professionnels, réseaux sociaux, jeux en ligne…
- **Installation de logiciels non autorisés**, y compris des applications personnelles.
- **Atteinte à la réputation** de l''entreprise ou à l''ambiance de travail, **harcèlement**.
- **Accès non autorisé** à des systèmes ou données, ou **contournement** des mesures de sécurité.
- **Surveillance ou enregistrement** de l''activité d''autrui sans consentement explicite de la personne ou de la direction.
- **Négligence** : poste laissé déverrouillé, information confidentielle laissée sans protection, envoi d''informations sensibles par un canal non sécurisé.

## 10. Sanctions

### 10.1 Principe

Toute violation de la charte peut entraîner des mesures proportionnées à sa gravité, décidées après examen des faits.

### 10.2 Mesures possibles

- **Restriction ou suspension** temporaire des accès informatiques.
- **Sanctions disciplinaires** : avertissement, mise à pied, voire licenciement en cas de faute grave ou répétée.
- **Poursuites** : en cas d''infraction grave (intrusion, vol de données, piratage), l''entreprise peut porter plainte.

### 10.3 Procédure

1. **Entretien** avec le collaborateur, invité à s''expliquer.
2. **Décision** après examen des faits et entretien.
3. **Documentation** de chaque étape, décision comprise.

### 10.4 Rôle de la direction

La direction, avec les responsables informatiques et les ressources humaines, applique la charte de manière équitable et transparente, dans le respect des droits des salariés.

## 11. Besoin d''en connaître

### 11.1 Principe

Chacun n''accède qu''aux informations, systèmes et ressources **nécessaires à sa mission**. Ce principe protège les données de l''entreprise, de ses clients et de ses partenaires, et réduit le risque de divulgation, accidentelle ou malveillante.

### 11.2 Règles d''accès

- Les accès sont **limités et personnalisés** selon le rôle de chacun.
- Ils sont **temporaires** et réévalués périodiquement.
- Toute demande d''accès ou de partage d''informations sensibles est validée par le responsable hiérarchique ou le responsable des données concernées.

### 11.3 Partage

Une information à laquelle vous avez accès ne se partage pas, **même avec un collègue**, sans nécessité professionnelle stricte.

### 11.4 Identifiants

- Chacun protège les identifiants et moyens d''accès qui lui sont confiés.
- Toute action réalisée avec un identifiant est **attribuée à son titulaire**.
- Perte ou soupçon de compromission : **information immédiate** du support technique.

### 11.5 Violation

Un accès non autorisé ou un partage inapproprié constitue une **infraction grave**. Il expose aux mesures du chapitre 10 et, le cas échéant, à un signalement aux autorités.

## 12. Formation et retours d''expérience

- L''entreprise organise régulièrement des formations aux bonnes pratiques, à la cybersécurité et aux nouveaux outils. **La participation est attendue.**
- Vos retours, suggestions et préoccupations sont les bienvenus : tech@jfexp.fr.

## Acceptation de la charte

> Je, soussigné(e), déclare avoir pris connaissance de la Charte informatique de l''entreprise et en accepter les termes. Je comprends que l''utilisation des ressources informatiques est régie par cette charte et que toute violation peut entraîner des mesures disciplinaires, voire des poursuites en cas d''infraction grave. Je m''engage à utiliser ces ressources de manière responsable, professionnelle et sécurisée. Je serai informé(e) de chaque mise à jour et m''engage à la respecter dès sa communication.

**Nom du collaborateur** · **Date** · **Signature du collaborateur** · **Signature du responsable**

> [!TODO]
> Préciser le circuit de signature (signature électronique, formulaire RH…) et l''endroit où les exemplaires signés sont conservés.

[[Catégorie:Règles]] [[Catégorie:Onboarding]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('organigramme', 'demarrage', 'Organigramme', 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
', 'organisation, équipe, onboarding', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('organigramme', 1, 'Organigramme', 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
', 'organisation, équipe, onboarding', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'organigramme' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'organigramme' AND body = 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'organigramme', 'Organigramme', 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
', 'organisation, équipe, onboarding' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'organigramme' AND body = 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
');
DELETE FROM facts WHERE slug = 'organigramme' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'organigramme' AND body = 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
');
INSERT INTO facts (slug, prop, value) SELECT 'organigramme', 'Catégorie', 'Organisation' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'organigramme' AND body = 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
');
INSERT INTO facts (slug, prop, value) SELECT 'organigramme', 'Catégorie', 'Onboarding' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'organigramme' AND body = 'Qui fait quoi chez JFEXP. Cliquez sur un pôle pour le mettre en avant, sur un titre de groupe pour le replier.

~~~organigramme
Jean-François SCHMITT | CEO
  Direction
    Thierry Saudreau | DG
    Ludivine « Charlie » | CFO
    Calvin « JC » | COO
  ODIAN
    Développement
      Ulyss « Moundir » | Développeur
      Ulric « Tonton » | Développeur
      Valentin « VLAD » | Développeur
      Thomas | Développeur | alternant
    Data & IA
      Jimmy « Djamil » | Data & IA
  ODIAN Next
    Sébastien « Pat » | Développeur
    Antoine | Développeur | alternant
~~~

## Contacts utiles

Support technique, sécurité, retours : voir la section *Qui contacter* de la [[charte-informatique]].

> [!TIP]
> Pour mettre à jour l''organigramme : **Modifier**, puis éditer le bloc *organigramme*. Une ligne = une personne (*Nom | Rôle | précision*), l''indentation indique le rattachement, une ligne sans « | » crée un pôle ou un groupe.

[[Catégorie:Organisation]] [[Catégorie:Onboarding]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('jfexp-simulation', 'general', 'JFEXP — la simulation', '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
', 'société, simulation, jfexp', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('jfexp-simulation', 1, 'JFEXP — la simulation', '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
', 'société, simulation, jfexp', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'jfexp-simulation' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'jfexp-simulation' AND body = '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'jfexp-simulation', 'JFEXP — la simulation', '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
', 'société, simulation, jfexp' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'jfexp-simulation' AND body = '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
');
DELETE FROM facts WHERE slug = 'jfexp-simulation' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'jfexp-simulation' AND body = '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'jfexp-simulation', 'Catégorie', 'Société' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'jfexp-simulation' AND body = '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'jfexp-simulation', 'Site', 'Béthune' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'jfexp-simulation' AND body = '> **Jet Fighter Experience** : la simulation tactique au service des forces armées.

## Notre premier métier

Fondée il y a une dizaine d''années, JFEXP est née de la **simulation tactique pour les forces armées**. C''est le socle historique de la société, et le savoir-faire dont sont issus ODIAN et ODIAN Next.

## Ce que nous faisons

- **Simulateurs de vol** équipés de casques de réalité virtuelle **Meta Quest 3S**, déployés chez nos clients. Leur mise en œuvre est décrite dans la notice *Devenir Aviateur*.
- **Production 2D / 3D** : modèles, environnements et visuels pour la simulation.
- **Capacité Field Engineer**, déployée depuis 6 ans : des ingénieurs basés à Béthune qui interviennent sur les bases militaires selon le besoin.

## Où

**[[Site::Béthune]]** est le cœur opérationnel et industriel de la société.

## Notre ADN

- Des codeurs et data scientists de très bon niveau.
- Une réputation solide auprès de nos clients.
- Des cycles courts : comprendre, développer, valider, livrer.
- Une croissance maîtrisée plutôt qu''une course au chiffre.

> [!TODO]
> À compléter : offres et formats d''intervention, types de clients (niveau NP), lien vers la notice *Devenir Aviateur*.

[[Catégorie:Société]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian', 'odian', 'ODIAN', '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
', 'société, odian', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian', 1, 'ODIAN', '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
', 'société, odian', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian', 'ODIAN', '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
', 'société, odian' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
DELETE FROM facts WHERE slug = 'odian' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian', 'Catégorie', 'Société' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian', 'Depuis', 'mars 2025' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian', 'Site', 'Béthune' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian' AND body = '> **Make complexity visible.**

## En une phrase

ODIAN est la solution conçue par JFEXP depuis [[Depuis::mars 2025]] pour **rendre lisible une situation complexe** à partir de sources de données hétérogènes. Elle construit une **situation opérationnelle commune** (COP) : data-centrique et interopérable par nature.

## Trois approches

| Approche | Ce que ça recouvre |
|---|---|
| **Multi** | Multi utilisateurs, multi domaines, multi champs |
| **Data** | La masse, l''ontologie, les algorithmes |
| **Outils** | Une trentaine d''outils-métiers |

## Le cycle de la donnée

**Donnée → Ontologie → Sécurité et interopérabilité → Algorithme et outil métier**

Les données arrivent sur la carte et, pour la plupart, dans des datalakes. Ordre de grandeur (nov. 2026) : **22 milliards** de positions enregistrées, **120 millions** d''objets.

## Le socle

- **Socle sémantique** : MIM, CXCSRM, correspondances APP-6 / MIL.
- **Sécurité** : Zero Trust (ZT) et DCS niveaux 1 et 2 (STANAG 4774 / 4778).
- **Interopérabilité** : FMN, avec un outil d''autodiagnostic de la session.

## Comment on y travaille

- Le travail s''organise en **sessions**, mais la donnée est **rattachée à la personne** selon son besoin d''en connaître, et non à la session.
- **JChat** (Joint Tactical Chat) assure la messagerie intégrée.

## L''équipe

Développement et Data & IA, à **[[Site::Béthune]]**, en cycles courts : plusieurs livraisons par semaine. Prochaine version majeure prévue en **janvier 2027**.

Le détail des briques est sur [[odian-panorama]], les sigles dans le [[glossaire]].

[[Catégorie:Société]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-next', 'odian', 'ODIAN Next', '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
', 'société, odian next, prototypes', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-next', 1, 'ODIAN Next', '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
', 'société, odian next, prototypes', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-next' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-next' AND body = '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-next', 'ODIAN Next', '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
', 'société, odian next, prototypes' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-next' AND body = '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
');
DELETE FROM facts WHERE slug = 'odian-next' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-next' AND body = '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-next', 'Catégorie', 'Société' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-next' AND body = '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-next', 'Site', 'Amsterdam' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-next' AND body = '> Défricher, innover, proposer : le laboratoire d''ODIAN.

## Mission

ODIAN Next est le **laboratoire de recherche appliquée et d''anticipation technologique** de JFEXP, basé à **[[Site::Amsterdam]]**. Son équipe est volontairement très réduite. Elle n''est pas soumise au rythme « comprendre, développer, livrer » ni à l''urgence d''un besoin immédiat.

## Deux rythmes complémentaires

| | Béthune (ODIAN) | Amsterdam (ODIAN Next) |
|---|---|---|
| **Rôle** | Comprendre, coder, livrer | Défricher, innover, proposer |
| **Rythme** | Plusieurs livraisons par semaine | Exploration, en avance de phase |
| **Production** | Fonctions intégrées à ODIAN | Prototypes et algorithmes |

## Le « store » de prototypes

ODIAN Next alimente une **bibliothèque de prototypes** dans laquelle Béthune vient chercher une réponse précise ou de l''inspiration. Comme dans une boutique, la vignette d''à côté mène souvent à une découverte imprévue.

## Du prototype au produit

Chaque prototype passe en **revue hebdomadaire collégiale** à Béthune, qui l''**achète**, le **valide** ou le **rejette** :

| Décision | Ce qui se passe | Côté client |
|---|---|---|
| **Achète** | Devient une fonction développée dans ODIAN | Jamais visible en tant que prototype |
| **Valide** | Retenu, sans intégration immédiate | Visible dans le store client d''ODIAN |
| **Rejette** | Abandonné | Jamais visible |

Dans le store client, l''opérationnel **voit** les prototypes mais ne peut pas les installer. Si l''un d''eux répond à son besoin :

1. Béthune fait une proposition technique et financière.
2. Béthune développe et livre.
3. Le client paie et est livré.

## L''équipe

Antoine (alternant), voir l''[[organigramme]].

> [!TODO]
> À compléter : modalités exactes du passage d''un prototype vers l''intégration (critères, format de présentation en revue), prototypes en cours.

[[Catégorie:Société]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-theatre', 'odian', 'ODIAN Théâtre', '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
', 'odian, scénarios, carto', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-theatre', 1, 'ODIAN Théâtre', '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
', 'odian, scénarios, carto', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-theatre' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-theatre', 'ODIAN Théâtre', '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
', 'odian, scénarios, carto' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-theatre' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Catégorie', 'Brique ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Rôle', 'Générateur de mission' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Nature', 'Plateforme' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Dépôt', 'JFEXP/odian_next_sandbox' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Sortie', 'SAPIENT' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Sortie', 'NVG' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-theatre', 'Relié à', 'ODIAN Patchbay' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-theatre' AND body = '> [[Rôle::Générateur de mission]] : poser des unités 3D sur fond cartographique et jouer des scénarios.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Plateforme]] |
| Dépôt | [[Dépôt::JFEXP/odian_next_sandbox]] |
| Sorties | [[Sortie::SAPIENT]], [[Sortie::NVG]] |
| Relié à | [[Relié à::ODIAN Patchbay]] (par Kafka) |

## En bref

- **Multijoueur** : camps bleu (allié), rouge (hostile) et vert (neutre ou observateur), avec un arbitre et un brouillard de guerre. Accès par simple lien.
- Avant le lancement, les joueurs posent les éléments de la bibliothèque ; ensuite, ils ne bougent plus, mais on peut ajouter des éléments de scénario.
- Anciennement *ODIAN Sable*.

[[Catégorie:Brique ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-patchbay', 'odian', 'ODIAN Patchbay', '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
', 'odian, démonstrateur', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-patchbay', 1, 'ODIAN Patchbay', '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
', 'odian, démonstrateur', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-patchbay' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-patchbay', 'ODIAN Patchbay', '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
', 'odian, démonstrateur' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-patchbay' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Catégorie', 'Brique ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Rôle', 'Lecteur de mission' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Nature', 'Démonstrateur' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Dépôt', 'JFEXP/odian_patchbay' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Version', 'v1.0' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-patchbay', 'Relié à', 'ODIAN Théâtre' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-patchbay' AND body = '> [[Rôle::Lecteur de mission]] : démonstrateur des interactions entre les sources (connecteurs) et l''environnement (carte).

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Dépôt | [[Dépôt::JFEXP/odian_patchbay]] |
| Version | [[Version::v1.0]] |
| Relié à | [[Relié à::ODIAN Théâtre]] |

## En bref

- Sert à concevoir et prototyper la **nouvelle version d''ODIAN**.
- Connecteurs, carte NVG, drones, flux Kafka.
- Agents IA : **humain dans la boucle** en permanence. L''agent conseille, l''opérateur décide.

[[Catégorie:Brique ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-forge', 'odian', 'ODIAN Forge', '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
', 'odian, simulation, flux', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-forge', 1, 'ODIAN Forge', '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
', 'odian, simulation, flux', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-forge' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-forge', 'ODIAN Forge', '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
', 'odian, simulation, flux' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-forge' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Catégorie', 'Brique ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Rôle', 'Générateur de flux simulés' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Nature', 'Produit' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Dépôt', 'JFEXP/odian_forge' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Relié à', 'ODIAN Théâtre' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-forge', 'Relié à', 'ODIAN Patchbay' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-forge' AND body = '> [[Rôle::Générateur de flux simulés]] : des flux réalistes, en temps réel, pour tester et démontrer.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Produit]] |
| Dépôt | [[Dépôt::JFEXP/odian_forge]] |
| Relié à | [[Relié à::ODIAN Théâtre]], [[Relié à::ODIAN Patchbay]] |

## En bref

- Émule des flux **en temps réel**, pas seulement des archives.
- Des points d''accès conformes aux formats réels : API HTTP et protocoles bidirectionnels.
- Aucune manipulation technique pour l''utilisateur : pas d''installation, de terminal ni de réglage réseau.

[[Catégorie:Brique ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-signatures', 'odian', 'ODIAN Signatures', '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
', 'odian, détection', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-signatures', 1, 'ODIAN Signatures', '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
', 'odian, détection', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-signatures' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-signatures', 'ODIAN Signatures', '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
', 'odian, détection' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-signatures' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-signatures', 'Catégorie', 'Brique ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-signatures', 'Rôle', 'Détection de comportements aériens' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-signatures', 'Nature', 'Démonstrateur' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-signatures', 'Entrée', 'Pistes XML' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-signatures' AND body = '> [[Rôle::Détection de comportements aériens]] à partir des pistes.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Démonstrateur]] |
| Entrée | [[Entrée::Pistes XML]] |

## En bref

Exemple de comportement détecté : un ravitailleur en orbite, puis des chasseurs qui entrent dans la zone.

[[Catégorie:Brique ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('odian-connecteurs', 'odian', 'ODIAN Connecteurs', '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
', 'odian, sources, data', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('odian-connecteurs', 1, 'ODIAN Connecteurs', '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
', 'odian, sources, data', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'odian-connecteurs' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'odian-connecteurs', 'ODIAN Connecteurs', '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
', 'odian, sources, data' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
DELETE FROM facts WHERE slug = 'odian-connecteurs' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Catégorie', 'Brique ODIAN' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Rôle', 'Gestion et supervision des sources' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Nature', 'Module' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Source', 'Météo' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Source', 'ACARS' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Source', 'METAR' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT INTO facts (slug, prop, value) SELECT 'odian-connecteurs', 'Source', 'Bases avions / navires' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'odian-connecteurs' AND body = '> [[Rôle::Gestion et supervision des sources]] de données.

| Propriété | Valeur |
|---|---|
| Nature | [[Nature::Module]] |
| Sources | [[Source::Météo]], [[Source::ACARS]], [[Source::METAR]], [[Source::Bases avions / navires]] |

## En bref

Une page unique pour brancher les sources de données et surveiller leur état.

[[Catégorie:Brique ODIAN]]
');
INSERT OR IGNORE INTO pages (slug, space_id, title, body, tags, visibility, owner, version, updated_by) VALUES ('wiki-semantique', 'general', 'Wiki sémantique — mode d''emploi', 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
', 'aide, sémantique', 'internal', 'jfs@jfexp.fr', 1, 'jfs@jfexp.fr');
INSERT OR IGNORE INTO page_versions (slug, version, title, body, tags, updated_at, updated_by, note) VALUES ('wiki-semantique', 1, 'Wiki sémantique — mode d''emploi', 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
', 'aide, sémantique', datetime('now'), 'jfs@jfexp.fr', 'Création');
DELETE FROM pages_fts WHERE slug = 'wiki-semantique' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'wiki-semantique' AND body = 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
');
INSERT INTO pages_fts (slug, title, body, tags) SELECT 'wiki-semantique', 'Wiki sémantique — mode d''emploi', 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
', 'aide, sémantique' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'wiki-semantique' AND body = 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
');
DELETE FROM facts WHERE slug = 'wiki-semantique' AND EXISTS (SELECT 1 FROM pages WHERE slug = 'wiki-semantique' AND body = 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
');
INSERT INTO facts (slug, prop, value) SELECT 'wiki-semantique', 'Catégorie', 'Aide' WHERE EXISTS (SELECT 1 FROM pages WHERE slug = 'wiki-semantique' AND body = 'Ce wiki s''inspire de **Semantic MediaWiki** : on décrit chaque chose **une fois**, dans sa page, et le wiki assemble seul les listes et les tableaux. Une fiche mise à jour met à jour chaque tableau qui en dépend.

## 1. Annoter : propriété et valeur

~~~
ODIAN Forge est un [[Nature::Produit]] dont le code est sur [[Dépôt::JFEXP/odian_forge]].
~~~

- Le texte s''affiche normalement ; la valeur devient **cliquable** et mène aux autres pages qui ont la même valeur.
- Si la valeur est le titre d''une page du wiki, elle devient un lien vers cette page.
- Plusieurs valeurs : répéter l''annotation, ou les séparer par « ; ».
- Afficher un autre texte : `[[Statut::Livré|en production]]`.

Les faits d''une page sont récapitulés dans l''encadré **Faits sur cette page**, en bas.

## 2. Classer : catégories

~~~
[[Catégorie:Brique ODIAN]]
~~~

La mention est invisible dans le texte. La page apparaît en bas de la fiche et dans la page de la catégorie, créée automatiquement.

## 3. Interroger : requêtes

~~~
{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}
~~~

Résultat, calculé en direct :

{{#ask: [[Catégorie:Société]]
|?Site
|mainlabel=Entité
}}

| Élément | Syntaxe |
|---|---|
| Catégorie | `[[Catégorie:X]]` |
| Valeur exacte | `[[Propriété::valeur]]` |
| Plusieurs valeurs possibles | `[[Propriété::A\|\|B]]` |
| Sauf | `[[Propriété::!valeur]]` |
| Contient | `[[Propriété::~*mot*]]` |
| A une valeur | `[[Propriété::+]]` |
| Supérieur, inférieur | `[[Propriété::>3]]`, `[[Propriété::<2027]]` |
| Colonne affichée | `?Propriété` ou `?Propriété=Libellé` |
| Présentation | `format=table`, `ul`, `ol`, `list`, `count` |
| Tri, ordre, nombre | `sort=Propriété`, `order=desc`, `limit=20` |
| Masquer la colonne Page | `mainlabel=-` |

La page [Requête](#/requete) permet d''essayer une requête avant de la coller dans une page.

## Propriétés automatiques

Chaque page porte déjà **Espace**, **Responsable**, **Tag** et **Visibilité** : on peut les interroger sans rien écrire.

## Bonnes pratiques

- **Vérifier les [propriétés existantes](#/proprietes)** avant d''en créer une nouvelle.
- Une seule orthographe : « Dépôt », pas « Depot » ; noms au singulier.
- Des valeurs courtes et régulières : « Démonstrateur », pas « c''est un démonstrateur ».

[[Catégorie:Aide]]
');
