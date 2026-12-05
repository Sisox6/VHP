# Preuves terrain · protocole

Ce dossier rassemble les **notes anonymisées** de nos entretiens et observations. Elles fondent le [dossier de cadrage](../framing.md) : chaque affirmation sur le problème doit pouvoir y être reliée.

> **Ce dépôt est public.** Rien ici ne doit permettre d'identifier une personne rencontrée ni l'établissement où elle travaille.

## Segments interrogés

| Code | Segment | Ce que nous voulons apprendre |
|---|---|---|
| `SOIN` | Cadres de santé, infirmiers et infirmières (en priorité de nuit) | Comment se passent concrètement les premières heures d'un mode dégradé ; ce qui manque le plus |
| `SI` | RSSI et DSI hospitaliers | Ce que prévoit le plan de continuité ; ce qui est fourni aux soignants pendant la restauration ; relations avec les éditeurs |
| `EDIT` | Éditeurs de logiciels de santé | Possibilité, conditions et coût d'un flux continu des données |
| `AUTRE` | Pharmacie, laboratoire, juristes, autres | Contraintes spécifiques (circuit du médicament, droit des données de santé) |

## Déroulé d'un entretien

1. **Avant** : obtenir le consentement éclairé (voir ci-dessous) ; noter dans la fiche ce que nous **supposons** avant l'entretien.
2. **Pendant** : méthode du *Mom Test*. On parle de la **dernière fois** que c'est arrivé, de faits et de comportements passés, pas de notre idée. On ne présente VHP qu'en fin d'entretien, si on le présente.
3. **Après** (dans les 24 h) : remplir la [fiche anonymisée](modele-fiche-entretien.md), la faire relire par un second membre de l'équipe, puis la committer.

Exemples de questions :
- « Racontez-moi la dernière fois que le système informatique est tombé dans votre service. »
- « Qu'avez-vous fait dans la première heure ? Qu'est-ce qui vous a le plus manqué ? »
- « Comment avez-vous retrouvé les traitements en cours des patients ? »
- « Que s'est-il passé quand le système est revenu ? Combien de temps la ressaisie a-t-elle pris ? »
- (DSI) « Avez-vous déjà demandé un export ou un flux à votre éditeur ? Comment a-t-il réagi, et combien cela a-t-il coûté ? »

## Consentement

Chaque personne rencontrée donne un **consentement éclairé** portant sur :
- l'utilisation de ses propos, **anonymisés**, dans ce dépôt public, le teaser et le site vitrine ;
- la possibilité d'être **contactée par le jury** d'Epitech pour confirmer l'échange.

Les **coordonnées** des personnes et les **preuves de consentement** sont conservées **hors du dépôt**, dans un espace privé de l'équipe. Par sécurité, le `.gitignore` bloque les fichiers dont le nom contient `consentement`, `contacts` ou `coordonnees`, ainsi que les dossiers `private/` et `brut/`. Si le jury demande une mise en relation, nous transmettons le contact en privé, avec l'accord de la personne.

## Règles d'anonymisation

| On écrit | On n'écrit jamais |
|---|---|
| Un code d'entretien : `E01`, `E02`… | Nom, prénom, initiales |
| Le rôle : « cadre de santé de nuit » | Le nom de l'établissement, du service ou de la ville |
| Le type d'établissement : « centre hospitalier, taille moyenne » | Une date d'incident précise qui permettrait de retrouver l'établissement |
| Le mois de l'entretien : « décembre 2026 » | Le nom d'un éditeur lorsqu'il permet d'identifier l'établissement |
| Des citations courtes, reformulées si besoin | Des enregistrements audio, des photos, des captures d'écran |

En cas de doute, on généralise (« un hôpital d'Île-de-France » devient « un centre hospitalier »).

## Index des fiches

| Code | Mois | Segment | Fiche |
|---|---|---|---|
| — | — | — | *Aucune fiche publiée à ce jour [à compléter après les entretiens de décembre 2026]* |

## Preuves documentaires (sources publiques)

Les chiffres publics qui établissent le problème (CERT Santé, ANS, Cour des comptes, retours d'expérience d'hôpitaux attaqués) sont listés avec leurs liens dans le [annexes du dossier de cadrage](../framing-annexes.md#a-sources-publiques-du-problème). Ils complètent les entretiens, sans les remplacer.
