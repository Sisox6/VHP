# Dossier de cadrage · VHP (Veilleuse hospitalière)

> Phase 1 · Idéation (T7). Problème, utilisateurs et produit en termes fonctionnels, sans choix technique. Sources détaillées, détail des concurrents, PBS et fonctions : [annexes](framing-annexes.md).

## 1. Le problème central

**Quand le système d'information (SI) d'un hôpital tombe, après une cyberattaque ou la panne d'un éditeur, les soignants perdent l'accès au dossier patient informatisé (DPI) et repassent au papier, sans les informations vitales du patient, parfois pendant des semaines.** Traitements en cours, horaires, allergies : plus rien n'est sûr. Après la crise, tout ce qui a été noté à la main est ressaisi, avec un risque d'erreur. Tout protège le SI (sauvegardes, plans de reprise) ; rien ne protège les premières heures du soin.

- **764** incidents de sécurité déclarés au CERT Santé en 2025 ([Caducée.net](https://www.caducee.net/actualite-medicale/16900/cybersecurite-en-sante-2025-les-rancongiciels-reculent-les-comptes-compromis-progressent.html)) ; **38 %** des signalements ont entraîné un mode dégradé ou une interruption de la prise en charge ([ANS](https://esante.gouv.fr/actualites/cybersecurite-un-niveau-de-menace-qui-s-installe-une-resilience-qui-s-organise)).
- Pour un hôpital attaqué, en moyenne **10 M€** de gestion de crise et de remédiation et **20 M€** de pertes de recettes ([Cour des comptes via Banque des Territoires](https://www.banquedesterritoires.fr/cybersecurite-des-etablissements-de-sante-une-reponse-tardive-et-incomplete-juge-la-cour-des)) ; à Versailles, **18 mois** pour rétablir le système ([Économie Matin](https://www.economiematin.fr/?p=177760)).
- **Preuves terrain** : entretiens de décembre 2026 (cadres de santé, soignants de nuit, RSSI, DSI), fiches anonymisées dans [`field-evidence/`](field-evidence/). **[__] entretiens réalisés à ce jour [à compléter]**. Si le terrain invalide le problème, nous pivotons.

## 2. Personas cibles

*Personas composites, construits à partir des sources publiques, à corriger après les entretiens.*

**Claire, cadre de santé de nuit dans un centre hospitalier de taille moyenne (segment visé en premier).** La nuit, elle coordonne plusieurs services.

| Heure | Ce qui se passe | Contournement actuel | Limite du contournement |
|---|---|---|---|
| 02:00 | Les écrans s'éteignent. | Procédure dégradée papier. | Fiches vierges : aucune donnée patient à jour. |
| 02:15 | Quel traitement pour la chambre 12 ? | Impressions de la veille, appel à la pharmacie. | Impressions incomplètes ; la pharmacie est elle aussi privée de logiciel. |
| 07:00 | Relève de l'équipe de jour. | Transmissions orales et papier. | Perte d'information, aucune traçabilité fiable. |
| J+10 | Retour du SI. | Tout le papier est ressaisi. | Des heures de travail, erreurs de recopie. |

**Le RSSI ou le DSI hospitalier (persona secondaire, prescripteur et acheteur).** Il sait restaurer le SI, mais pas donner aux soignants les données du patient pendant les jours que prend la restauration. Il porte les demandes de financement (programme CaRE).

**Segment visé en premier :** les équipes soignantes des centres hospitaliers. **Ensuite :** les RSSI et DSI.

## 3. Proposition de valeur

**VHP est un « dossier minimum de crise » toujours disponible, hors de la zone de panne.**

- **Avant** : copie en continu, à sens unique, les informations vitales de chaque patient hospitalisé (identité, traitements en cours, plan de soins, allergies, derniers résultats critiques), en dehors du SI.
- **Pendant** : les soignants consultent ce dossier et notent les soins sur des postes de secours, même sans réseau, avec un accès d'urgence indépendant de l'annuaire de l'hôpital.
- **Après** : les saisies de crise sont vérifiées par les soignants, puis réintégrées automatiquement dans le DPI.

**Bénéfice opérationnel :** les informations vitales en **quelques minutes plutôt qu'en quelques heures**, et **zéro ressaisie** après la crise. VHP ne remplace ni le DPI ni les sauvegardes : il prend le relais pendant la crise.

## 4. Analyse de l'existant et des concurrents

| Alternative | Type | Où elle échoue pour nos personas | Pourquoi on l'utilise quand même |
|---|---|---|---|
| Procédures papier, kit de résilience de l'ANS | Indirecte | Aucune donnée patient à jour ; ressaisie après la crise | Gratuit, toujours disponible, prévu dans les plans de continuité |
| Sauvegarde hors ligne du DPI | Indirecte | Jours ou semaines de restauration ; en SaaS, dépend de l'éditeur | Indispensable à la reprise : reste nécessaire avec VHP |
| DMP / Mon espace santé | Indirecte | Documents déposés, pas les soins en cours de l'hospitalisation | Déjà déployé au niveau national, sans coût pour l'hôpital |
| Epic BCA, Oracle Health 724Access (consultation de secours du DPI) | Directe | Un seul éditeur chacun ; surtout en lecture ; ressaisie manuelle après ; très peu présents en France | Fournis à leurs clients dans l'écosystème de l'éditeur |
| Projet CKISA (Docaposte) | À surveiller | En développement, informations publiques limitées | — |

**Ce qui différencie VHP :** il fonctionne avec tous les éditeurs (les DPI des hôpitaux français viennent d'autres éditeurs : Dedalus, Softway Medical, Nexus, Evolucare…), hors de la zone de panne, sans ressaisie, et il est pensé pour la cyberattaque (retour au dernier état sain). Sources pour Epic BCA, Oracle 724Access et CKISA : **[à compléter]**.
