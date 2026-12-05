# Dossier de cadrage · annexes

Compléments du [dossier de cadrage](framing.md), qui tient en une page : sources publiques du problème, détail des concurrents, PBS et fonctions. Aucun choix technique n'est fait ici ; les options sont comparées dans [`feasibility.md`](feasibility.md) et tranchées en phase 2.

---

## A. Sources publiques du problème

| Constat | Chiffre | Source |
|---|---|---|
| Incidents de sécurité SI déclarés au CERT Santé en 2025 | **764** (749 en 2024, 581 en 2023) | [Caducée.net](https://www.caducee.net/actualite-medicale/16900/cybersecurite-en-sante-2025-les-rancongiciels-reculent-les-comptes-compromis-progressent.html) |
| Signalements 2025 ayant entraîné un mode dégradé ou une interruption de la prise en charge | **38 %** | [ANS · esante.gouv.fr](https://esante.gouv.fr/actualites/cybersecurite-un-niveau-de-menace-qui-s-installe-une-resilience-qui-s-organise) |
| Évolution de la menace en un an | Rançongiciels **−30 %**, hausse des comptes compromis, fuites, escroqueries | [ANS · esante.gouv.fr](https://esante.gouv.fr/actualites/cybersecurite-un-niveau-de-menace-qui-s-installe-une-resilience-qui-s-organise) |
| Incidents d'origine malveillante traités par le CERT Santé, 2024 → 2025 | **+22 %** | [Acteurs publics](https://acteurspublics.fr/articles/les-systemes-numeriques-de-sante-demeurent-tres-vulnerables-en-matiere-de-cybersecurite/) |
| Coût moyen pour un hôpital attaqué | **10 M€** de gestion de crise et remédiation + **20 M€** de pertes de recettes | [Cour des comptes via Banque des Territoires](https://www.banquedesterritoires.fr/cybersecurite-des-etablissements-de-sante-une-reponse-tardive-et-incomplete-juge-la-cour-des) |
| Hôpital de Versailles (déc. 2022) | **18 mois** pour rétablir le système, activité **−20 %** | [Économie Matin](https://www.economiematin.fr/?p=177760) |
| Hôpital de Dax (2021) | ~**2,3 M€**, « un marathon qui dure des mois » | [Assemblée nationale](https://questions.assemblee-nationale.fr/dyn/16/questions/QANR5L16QE9626.pdf) · [Infirmiers.com](https://www.infirmiers.com/aides-soignants-ap/actualites/cyberattaques-pris-conscience-de-notre-vulnerabilite-numerique) |
| Pontarlier, nuit du 18 au 19 octobre 2025 | Attaque, retour au papier et au crayon | Récit public du RSSI du CHI de Haute-Comté, « Lundi de la cybersécurité », ARCSI, juin 2026 · Le Quotidien du Médecin, 20/10/2025 [URL à compléter] |
| Les éditeurs tombent aussi | Logiciel médical Weda redémarré en mode dégradé après une cyberattaque (nov. 2025) | Le Quotidien du Médecin, novembre 2025 [URL à compléter] |

Les entretiens de terrain complètent ces sources sans les remplacer : voir [`field-evidence/`](field-evidence/).

---

## B. Détail des concurrents

| Solution | Type | Ce qu'elle fait | Où elle échoue pour nos personas | Pourquoi on l'utilise quand même |
|---|---|---|---|---|
| Procédures papier, kit de résilience de l'ANS | Indirecte | Continuer à soigner à la main | Pas de données patient à jour ; ressaisie après la crise | Gratuit, toujours disponible, déjà prévu dans les plans de continuité |
| Sauvegarde hors ligne du DPI | Indirecte | Restaurer le SI | Jours ou semaines (Versailles : 18 mois) ; en SaaS, dépend de l'éditeur | Indispensable à la reprise : elle reste nécessaire avec VHP |
| DMP / Mon espace santé | Indirecte | Consulter des documents en ligne | Documents déposés (comptes rendus, ordonnances), pas les soins en cours de l'hospitalisation | Déjà déployé au niveau national, sans coût pour l'hôpital |
| **Epic BCA** (Business Continuity Access) | **Directe** | Consultation de secours du DPI Epic (postes BCA, rapports imprimables, saisie limitée) | Un seul éditeur ; surtout lecture et impression ; ressaisie manuelle après ; Epic très peu présent en France | Fourni dans l'écosystème Epic à ses clients |
| **Oracle Health 724Access** (ex-Cerner) | **Directe** | Visionneuse de secours du DPI Oracle Health | Un seul éditeur ; lecture seule ; peu présent en France | Fourni dans l'écosystème Oracle Health à ses clients |
| Projet CKISA (Docaposte) | À surveiller | Solution de repli en cours de développement | Informations publiques limitées | — |

> Sources à compléter pour Epic BCA, Oracle 724Access et CKISA (pages éditeurs, retours d'expérience) **[à compléter]**. À vérifier : les éditeurs de DPI français proposent-ils déjà une consultation de secours ?

**Lecture.** Les concurrents directs prouvent que le besoin est réel, mais chacun ne protège que son propre logiciel. Les DPI des hôpitaux français viennent d'autres éditeurs (Dedalus, Softway Medical, Nexus, Evolucare…).

### Comparatif « pendant la crise »

| Pendant la crise | Papier, kit ANS | Sauvegardes | Epic BCA, Oracle 724Access | **VHP** |
|---|---|---|---|---|
| Utilisable dès la première heure | Oui | Non : jours ou semaines | Oui | **Oui** |
| Données du patient à jour | Non | Après restauration | Oui | **Oui, dossier minimum** |
| Fonctionne avec tout DPI | Oui | Oui | Non : un seul éditeur | **Oui** |
| Saisie pendant la crise, puis réintégration | Non : ressaisie | Sans objet | Limitée : ressaisie | **Oui, automatique** |

### Ce qui différencie VHP

1. **Multi-éditeurs.** Un hôpital utilise de très nombreuses applications (dossier patient, laboratoire, pharmacie…), souvent de fabricants différents. VHP rassemble l'essentiel de chacune, quel que soit l'éditeur.
2. **Hors de la zone de panne.** Indépendant de l'éditeur, du réseau et de l'annuaire de l'hôpital ; consultable sur place, même sans réseau.
3. **Zéro ressaisie.** Les soins notés pendant la crise reviennent automatiquement dans le DPI.
4. **Pensé pour la cyberattaque**, pas seulement pour la panne : repère les données corrompues juste avant l'incident et revient au dernier état sain.
5. **Pensé pour la France** *(intention de conception)* : hébergement certifié HDS, RGPD, référentiels d'interopérabilité de l'ANS. Les concurrents directs sont américains.
6. **Investissement raisonnable** *(intention, prix non chiffré)* face à une crise qui peut coûter jusqu'à 30 M€ ; le programme public CaRE (750 M€ sur 5 ans, [Next](https://next.ink/163968/cybersecurite-la-cour-des-comptes-met-les-hopitaux-en-pls/)) est un levier de financement.

---

## C. PBS · Product Breakdown Structure

> Le PBS décrit **de quoi le produit est fait**, pas comment ni quand on le construit. Aucun composant n'implique un choix de technologie.

```
VHP · Veilleuse hospitalière
├── 1. Collecte
│   ├── 1.1 Connecteurs DPI (flux standards de santé, exports éditeurs)
│   ├── 1.2 Connecteurs des applications annexes (laboratoire, pharmacie, admissions)
│   └── 1.3 Passerelle à sens unique (de l'hôpital vers VHP, jamais l'inverse en temps normal)
├── 2. Coffre de crise
│   ├── 2.1 Dossier minimum de crise (identité, traitements, plan de soins, allergies, résultats critiques)
│   ├── 2.2 Historique versionné des états du dossier
│   ├── 2.3 Détecteur d'anomalies et de dernier état sain
│   └── 2.4 Copies de secours réparties (emplacements à comparer en phase 2)
├── 3. Poste de secours (application des soignants)
│   ├── 3.1 Consultation du dossier minimum
│   ├── 3.2 Saisie de crise (administrations, observations, transmissions)
│   ├── 3.3 Fonctionnement hors ligne et synchronisation entre postes
│   └── 3.4 Impression de secours (fiches patient pré-remplies)
├── 4. Accès d'urgence
│   ├── 4.1 Annuaire de secours indépendant de celui de l'hôpital
│   ├── 4.2 Déclenchement et fin du mode crise
│   └── 4.3 Journal d'audit des accès et des saisies
├── 5. Réintégration
│   ├── 5.1 File des saisies de crise
│   ├── 5.2 Validation par les soignants (rapprochement avec le DPI restauré)
│   ├── 5.3 Retour des données vers le DPI
│   └── 5.4 Rapport post-crise
├── 6. Supervision et administration
│   ├── 6.1 Console d'administration (établissement, services, postes, utilisateurs)
│   ├── 6.2 Tableau de bord de santé des flux et des indicateurs de reprise
│   └── 6.3 Mode exercice (simulation de crise sur données fictives)
└── 7. Socle sécurité et conformité (transverse)
    ├── 7.1 Chiffrement et gestion des clés
    ├── 7.2 Traçabilité et conservation des preuves
    └── 7.3 Cadre de conformité santé (hébergement HDS, RGPD, interopérabilité)
```

## D. Fonctions rattachées au PBS

| # | Fonction (ce que le produit permet) | Composant PBS |
|---|---|---|
| F1 | Recevoir en continu les données vitales des patients depuis le DPI, quel que soit l'éditeur | 1.1 |
| F2 | Compléter le dossier avec les données du laboratoire, de la pharmacie et des admissions | 1.2 |
| F3 | Garantir qu'aucune donnée ni commande ne remonte de VHP vers le SI en temps normal | 1.3 |
| F4 | Construire et tenir à jour le dossier minimum de crise de chaque patient hospitalisé | 2.1 |
| F5 | Conserver l'historique des versions du dossier pour pouvoir revenir en arrière | 2.2 |
| F6 | Repérer des données incohérentes ou corrompues et désigner le dernier état sain | 2.3 |
| F7 | Maintenir plusieurs copies du dossier dans des emplacements indépendants | 2.4 |
| F8 | Afficher rapidement le dossier minimum d'un patient, par service ou par chambre | 3.1 |
| F9 | Noter une administration de médicament, une observation ou une transmission pendant la crise | 3.2 |
| F10 | Consulter et saisir sans réseau, puis fusionner les saisies de plusieurs postes sans perte | 3.3 |
| F11 | Imprimer des fiches patient pré-remplies si aucun poste n'est utilisable | 3.4 |
| F12 | Authentifier les soignants quand l'annuaire de l'hôpital est compromis | 4.1 |
| F13 | Déclencher le mode crise, puis le clore, de façon contrôlée | 4.2 |
| F14 | Tracer qui a consulté ou saisi quoi, et quand | 4.3 |
| F15 | Regrouper les saisies de crise en attente de réintégration | 5.1 |
| F16 | Faire valider chaque saisie par un soignant avant son retour dans le DPI | 5.2 |
| F17 | Renvoyer les saisies validées vers le DPI restauré, sans ressaisie | 5.3 |
| F18 | Produire un bilan de la crise (durée, saisies, écarts) | 5.4 |
| F19 | Paramétrer l'établissement, ses services, ses postes de secours et ses utilisateurs | 6.1 |
| F20 | Surveiller la fraîcheur des données (perte maximale, délai de mise à disposition) | 6.2 |
| F21 | Organiser des exercices de crise sur données fictives | 6.3 |
| F22 | Protéger les données au repos et en transit, et gérer les clés | 7.1 |
| F23 | Conserver des preuves exploitables en cas d'enquête ou d'audit | 7.2 |
| F24 | Documenter la conformité (hébergement HDS, RGPD, interopérabilité) | 7.3 |

Chaque composant de niveau 1 constitue un **lot fonctionnel** pour l'équipe de phase 2 (voir les [fiches de poste](../recruitment/job-descriptions/)).
