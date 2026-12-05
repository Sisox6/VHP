<p align="center"><img src="assets/branding/banner.png" alt="VHP · Veilleuse hospitalière" width="100%"></p>

# VHP · Veilleuse hospitalière

> **Le 50 mots.** VHP (Veilleuse hospitalière) assure la continuité des soins quand le système informatique d'un hôpital tombe, à la suite d'une cyberattaque ou d'une panne. Il conserve en permanence une copie sécurisée des informations vitales des patients, consultable pendant la crise. Les soins notés pendant la panne sont ensuite réintégrés automatiquement, sans ressaisie.

**Site vitrine : https://sisox6.github.io/VHP/**

*Le système peut tomber. Le soin, lui, ne doit pas s'arrêter.*

Projet de fin d'études (ESP) Epitech Paris · MSc 1 · **Phase 1 · Idéation (T7)**. Aucun code produit à ce stade : ce dépôt contient le cadrage, la faisabilité et les supports de promotion.

---

## Sommaire

| Livrable | Lien |
|---|---|
| Le 50 mots | [ci-dessus](#vhp--veilleuse-hospitalière) |
| Site vitrine (GitHub Pages) | https://sisox6.github.io/VHP/ · source : [`site/`](site/) |
| Dossier de cadrage (une page) : problème, personas, valeur, **analyse de l'existant et des concurrents** | [`docs/ideation/framing.md`](docs/ideation/framing.md) |
| Annexes du cadrage : sources publiques, détail des concurrents, PBS et fonctions | [`docs/ideation/framing-annexes.md`](docs/ideation/framing-annexes.md) |
| Étude de faisabilité (technique, légale, économique) et hypothèse la plus risquée | [`docs/ideation/feasibility.md`](docs/ideation/feasibility.md) |
| Preuves terrain : protocole et modèle de fiche anonymisée | [`docs/ideation/field-evidence/`](docs/ideation/field-evidence/) |
| Fiches de poste pour le Mercato | [`docs/recruitment/job-descriptions/`](docs/recruitment/job-descriptions/) |
| Teaser vidéo (~2 min) | [`assets/teaser.mp4`](assets/teaser.mp4) · source Remotion : [`teaser/`](teaser/) |
| Affiche A3 | [PDF](assets/branding/poster-a3.pdf) · [PNG](assets/branding/poster-a3.png) |
| Logo et bannière | [`logo.png`](assets/branding/logo.png) · [`banner.png`](assets/branding/banner.png) · sources : [`assets/branding/src/`](assets/branding/src/) |
| Présentation de la keynote T7 | [`presentations/pitch-t7.pdf`](presentations/pitch-t7.pdf) |
| Présentation 3 slides | [`presentations/proposition-3-slides.pdf`](presentations/proposition-3-slides.pdf) |

## En bref

| | |
|---|---|
| **Le problème** | 764 incidents de sécurité déclarés par les établissements de santé en 2025, dont 38 % ont entraîné un mode dégradé ou une interruption des soins ([ANS](https://esante.gouv.fr/actualites/cybersecurite-un-niveau-de-menace-qui-s-installe-une-resilience-qui-s-organise)). Les soignants perdent le dossier patient et repassent au papier. |
| **La solution** | Un dossier minimum de crise, copié en continu hors du SI (**avant**), consultable et complétable même sans réseau (**pendant**), réintégré sans ressaisie (**après**). |
| **La différence** | Multi-éditeurs, hors de la zone de panne, zéro ressaisie, pensé pour la cyberattaque. Les outils existants (Epic BCA, Oracle 724Access) ne protègent qu'un seul éditeur. |
| **Le risque principal** | L'accès continu aux flux des éditeurs de logiciels : plan de traitement dans la [faisabilité](docs/ideation/feasibility.md#4-hypothèse-la-plus-risquée). |
| **L'équipe visée** | 3 fondateurs + 4 partners : backend et interopérabilité santé, mobile et hors ligne, sécurité et cryptographie, cloud et DevOps. |

## Arborescence

```
.
├── docs/
│   ├── ideation/
│   │   ├── field-evidence/     # Protocole d'entretien et fiches anonymisées
│   │   ├── framing.md          # Une page : problème, personas, valeur, concurrents
│   │   ├── framing-annexes.md  # Sources, détail des concurrents, PBS, fonctions
│   │   └── feasibility.md      # Faisabilité technique, légale, économique, hypothèse risquée
│   └── recruitment/
│       └── job-descriptions/   # Fiches de poste (Mercato phase 2)
├── assets/
│   ├── branding/               # logo.png, banner.png, affiche A3 (PNG, PDF), sources
│   └── teaser.mp4              # Teaser ~2 min
├── presentations/              # pitch-t7.pdf, proposition-3-slides.pdf
├── site/                       # Site vitrine (GitHub Pages)
├── teaser/                     # Source Remotion du teaser
└── .github/workflows/pages.yml # Déploiement du site vitrine
```

## Équipe

Sofiane FETTAH · [Membre 2] · [Membre 3]

## Confidentialité

Ce dépôt est public. Aucune information ne permet d'identifier les personnes rencontrées ni leurs établissements. Les coordonnées et les preuves de consentement sont conservées hors du dépôt (voir le [protocole](docs/ideation/field-evidence/README.md)). Le développement futur se fera uniquement sur des données synthétiques.
