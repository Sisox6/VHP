# Étude de faisabilité tripartite · VHP (Veilleuse hospitalière)

> Phase 1 · Idéation (T7). On identifie ce que le problème **impose** à toute solution et on **compare des options**. Aucune technologie n'est choisie ici : ce choix appartient à la phase 2.
> Les valeurs entre crochets `[à compléter]` ne sont pas encore établies : nous ne publions aucun chiffre non sourcé.

Voir aussi : [dossier de cadrage](framing.md) (problème, personas, concurrents) et ses [annexes](framing-annexes.md) (sources, PBS, fonctions).

---

## 1. Faisabilité technique

### Ce que le problème impose

| Contrainte | Pourquoi elle s'impose | Composant PBS |
|---|---|---|
| Lire les données de **nombreux éditeurs** | Un hôpital français utilise plusieurs logiciels (DPI, laboratoire, pharmacie…) d'éditeurs différents | 1.1, 1.2 |
| Fonctionner **hors de la zone de panne** | Une attaque touche le réseau, l'annuaire et parfois l'éditeur lui-même | 2.4, 4.1 |
| Fonctionner **sans réseau** sur les postes de secours | Le réseau de l'hôpital peut être coupé volontairement pendant la crise | 3.3 |
| Ne **jamais servir de porte d'entrée** vers le SI | VHP concentre des données vitales : c'est une cible | 1.3, 7.1 |
| **Réintégrer** les saisies sans ressaisie | C'est la promesse « zéro ressaisie » | 5.x |

### Dépendances externes et sources de données

- **Flux des éditeurs de DPI** : standards de santé (HL7 v2, FHIR) et exports propriétaires. Leur disponibilité dépend de chaque éditeur : c'est notre **hypothèse la plus risquée** (voir §4).
- **Flux internes déjà existants** : messages qui circulent entre le DPI et le laboratoire, la pharmacie, les admissions, ou vers le DMP. Ce sont des données de l'hôpital en transit, une source alternative aux exports éditeurs.
- **Référentiels nationaux** : référentiels d'interopérabilité de l'ANS ; identité nationale de santé (INS) pour rapprocher un même patient entre logiciels.
- **Matériel** : postes de secours dans les services (ordinateurs, tablettes) capables de fonctionner seuls ; imprimante de secours pour les fiches pré-remplies.

### Points de blocage identifiés

| Point dur | Description | Piste à étudier en phase 2 |
|---|---|---|
| Fusion hors ligne sans conflit | Plusieurs postes saisissent sans réseau, puis tout doit fusionner sans perte | Modèles de données conçus pour la fusion (journal d'événements, structures sans conflit) |
| Identité d'urgence | S'authentifier quand l'annuaire (Active Directory) est compromis | Annuaire de secours indépendant, comptes de crise, cartes professionnelles |
| Dernier état sain | Les attaquants peuvent altérer des données juste avant l'arrêt | Historique versionné, détection d'anomalies, choix manuel assisté |
| Flux à sens unique | VHP ne doit jamais pouvoir écrire dans le SI en temps normal | Passerelle unidirectionnelle (logicielle ou matérielle) |
| Sécurité de VHP lui-même | Concentration de données vitales | Chiffrement de bout en bout, gestion des clés, durcissement, audits |
| Hétérogénéité des éditeurs | Chaque DPI expose ses données différemment | Connecteurs par éditeur, modèle pivot commun |

### Options d'architecture à comparer en phase 2

| Option | Atouts | Limites |
|---|---|---|
| Tout cloud (hébergeur HDS distinct de l'éditeur du DPI) | Hors de la zone de panne de l'hôpital, mutualisable | Inutilisable si l'accès Internet de l'hôpital est coupé |
| Boîtier sur site | Disponible même sans Internet | Peut être touché par l'attaque, maintenance physique |
| Hybride | Combine les deux | Plus complexe à opérer et à sécuriser |

Principe envisagé : appliquer la **règle 3-2-1** au soin (une copie chez un hébergeur HDS, une copie sur site, un cache local chiffré sur les postes de secours). À valider en phase 2.

**Indicateurs à afficher dès la conception :** perte maximale de données admissible (RPO, ordre de grandeur visé : quelques minutes) et délai avant consultation (RTO, objectif : moins de 15 minutes). Cibles à confirmer avec le terrain.

### Démontrable sans vraies données de patients

Le concept peut être prouvé de bout en bout **sans éditeur partenaire et sans donnée réelle** :

- patients synthétiques générés avec **Synthea** (open source, export FHIR) ;
- serveur FHIR de test (**HAPI FHIR**) ;
- un **DPI open source** (OpenEMR, OpenMRS ou GNU Health) que l'on fait tomber volontairement pour simuler la panne ;
- l'**espace de tests d'interopérabilité de l'ANS**.

Ces outils servent au banc d'essai, ils ne constituent pas un choix de stack pour le produit.

---

## 2. Faisabilité légale et réglementaire

> Analyse préliminaire, **à faire valider par un juriste** (le groupe dispose de contacts avocats).

### Données traitées et base légale

| Donnée | Nature | Remarque |
|---|---|---|
| Identité du patient | Donnée personnelle | Nécessaire au rapprochement entre logiciels (INS) |
| Traitements, plan de soins, allergies, résultats | **Donnée de santé** (catégorie particulière, art. 9 RGPD) | Cœur du dossier minimum de crise |
| Identité et actions des soignants | Donnée personnelle | Authentification, journal d'audit |

- **Responsable de traitement : l'hôpital.** Les données lui appartiennent. VHP agit comme **sous-traitant** (art. 28 RGPD), comme l'éditeur du DPI.
- **Base légale envisagée** : mission d'intérêt public ou obligation légale de l'établissement (art. 6), et, pour les données de santé, la nécessité aux fins de prise en charge sanitaire (art. 9.2.h). À confirmer par le DPO de l'établissement et un juriste.
- **Minimisation** : VHP ne copie que le dossier minimum de crise, pas le dossier complet.

### Réglementations sectorielles

- **Hébergement de données de santé (HDS)** : obligatoire pour héberger des données de santé pour le compte d'un établissement. Contrat d'hébergement avec les clauses obligatoires de l'art. R.1111-11 du Code de la santé publique ; données hébergées dans l'EEE.
- **Analyse d'impact (AIPD)** : obligatoire pour un traitement de données de santé à grande échelle.
- **Interopérabilité opposable** en santé : référentiels de l'ANS, décret de mars 2026 sur le contrôle de conformité.
- **Directive NIS2** : les établissements de santé font partie des entités concernées ; VHP s'inscrit dans leurs obligations de continuité. Conditions exactes de la transposition française à vérifier.
- **Dispositif médical ?** À vérifier : un logiciel qui affiche et transmet des données sans aide à la décision ne relève a priori pas du règlement (UE) 2017/745, mais la qualification doit être confirmée (guide MDCG 2019-11).
- **IA** : aucune fonction d'IA n'est prévue à ce stade. Si la détection d'anomalies (F6) en utilisait, le règlement européen sur l'IA devrait être examiné.

### Nos droits sur les données et les services tiers

- L'éditeur du DPI est sous-traitant de l'hôpital : il traite sur instruction et **doit restituer les données**. Il ne peut pas bloquer l'hôpital, mais il contrôle **la manière** (API, format, prix) et sa propriété intellectuelle : pas de lecture directe de sa base ni d'extraction non autorisée.
- **Data Act** : portabilité en formats ouverts, interdiction des obstacles techniques artificiels, suppression des frais de changement de fournisseur cloud au **12 janvier 2027** ([source](https://donneespersonnelles.fr/data-act-guide)). Limite : il vise surtout le changement de fournisseur, moins la copie continue en parallèle.

### Accords nécessaires pour le produit réel

1. Contrat de sous-traitance RGPD (art. 28) entre l'hôpital et VHP.
2. Contrat d'hébergement HDS.
3. Instruction écrite ou avenant de l'hôpital à son éditeur pour l'accès aux flux.
4. Convention technique avec l'éditeur (facultative, mais souhaitable).
5. Validations internes de l'établissement : DPO, AIPD, registre des traitements, homologation par le RSSI, information des patients.

### Pendant le projet étudiant

Nous travaillons **uniquement sur des données synthétiques**. Aucune donnée personnelle n'est traitée : ni HDS ni AIPD ne sont requis à ce stade. Le cadre ci-dessus décrit le produit réel.

---

## 3. Viabilité économique

> Tous les montants de coûts et de prix sont **à chiffrer** : nous indiquons la méthode et les hypothèses, pas des chiffres inventés.

### Principaux postes de coûts (fonctionnement du produit réel)

| Poste | Ce qui le fait varier | Ordre de grandeur |
|---|---|---|
| Hébergement HDS (copie distante) | Nombre de lits, volume du dossier minimum, nombre de copies | [à compléter : devis hébergeurs HDS] |
| Matériel sur site (boîtier, postes de secours) | Option d'architecture retenue, nombre de services | [à compléter] |
| Connecteurs éditeurs | Nombre d'éditeurs, éventuels frais d'accès aux flux | [à compléter : réponse des éditeurs, voir §4] |
| Certification et conformité (HDS, audits de sécurité, tests d'intrusion) | Périmètre de certification | [à compléter] |
| Support et astreinte | Disponibilité 24 h/24 attendue pendant une crise | [à compléter] |
| Accompagnement et exercices de crise | Fréquence des exercices par établissement | [à compléter] |
| Assurance responsabilité professionnelle | Criticité du service | [à compléter] |

### Revenus et financement

- **Modèle envisagé** : abonnement annuel par établissement, éventuellement modulé par taille (nombre de lits ou de services). Prix cible : [à compléter].
- **Valeur pour l'acheteur** : une attaque coûte en moyenne 10 M€ de gestion de crise et 20 M€ de pertes de recettes à un hôpital ([Cour des comptes, janv. 2025](https://www.banquedesterritoires.fr/cybersecurite-des-etablissements-de-sante-une-reponse-tardive-et-incomplete-juge-la-cour-des)). Réduire la durée du mode dégradé et supprimer la ressaisie a une valeur mesurable.
- **Financement public** : le programme **CaRE** (750 M€ sur 5 ans pour la cybersécurité des établissements de santé, [source](https://next.ink/163968/cybersecurite-la-cour-des-comptes-met-les-hopitaux-en-pls/)) peut financer l'acquisition. Éligibilité exacte de VHP à vérifier.
- **Canaux d'achat** : marchés publics hospitaliers, groupements d'achat, groupements hospitaliers de territoire (mutualisation).

### Hypothèses explicites

1. Les établissements financent la continuité des soins sur leur budget de cybersécurité ou via CaRE.
2. Le dossier minimum reste petit par rapport au dossier complet, ce qui limite le coût d'hébergement.
3. L'accès aux flux ne fait pas l'objet de frais prohibitifs de la part des éditeurs (voir §4).

---

## Cohérence des trois axes

- L'**hébergement HDS** (légal) est un **poste de coût** (économique) et contraint l'**architecture** (technique).
- L'**accès aux flux des éditeurs** est à la fois un point dur **technique**, une question de **droits** (sous-traitance, Data Act) et un risque **économique** (frais d'accès).
- La **minimisation** RGPD (dossier minimum) réduit aussi les coûts d'hébergement et la surface d'attaque.
- Le **développement sur données synthétiques** rend le projet étudiant faisable sans HDS ni AIPD, tout en préparant le cadre du produit réel.

---

## 4. Hypothèse la plus risquée

> **Les éditeurs de DPI laisseront-ils l'hôpital extraire ses flux en continu, à un coût acceptable ?**

Si la réponse est non, VHP ne peut pas tenir sa promesse multi-éditeurs.

**Comment nous la traitons :**

1. **Capter les flux qui circulent déjà** dans l'hôpital (vers le laboratoire, la pharmacie, le DMP) : ce sont des données de l'hôpital en transit, l'éditeur n'a pas à intervenir.
2. **Clauses de continuité et de réversibilité** dans les marchés publics de l'hôpital.
3. **Faire de l'éditeur un allié** : VHP réduit sa responsabilité en cas de panne et devient un argument de vente.
4. **Démontrer le concept sur un DPI open source**, même sans éditeur partenaire.

**Test terrain (décembre 2026)**, question posée aux DSI : « Avez-vous déjà demandé un export ou un flux à votre éditeur ? Comment a-t-il réagi, et combien cela a-t-il coûté ? » Résultats consignés dans [`field-evidence/`](field-evidence/) **[à compléter]**.
