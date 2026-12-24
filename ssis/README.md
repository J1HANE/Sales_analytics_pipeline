# Partie 2 — Chargement des ventes avec SSIS

Le package [Charge_DM_Ventes.dtsx](ETL_Ventes_2019/Charge_DM_Ventes.dtsx) charge les classeurs Excel du dossier [data](../data/) dans le datamart `DM_Ventes`. La version testée utilise Visual Studio 2019 avec l’extension Integration Services Projects et le pilote Excel ACE 32 bits disponible sur le poste. Le cahier des charges prévoit Visual Studio 2022.

## Exécuter le package

1. Ouvrir [la solution](ETL_Ventes_2019/ETL_Ventes_2019.sln) dans Visual Studio 2019. La cible du projet est SQL Server 2022.
2. Dans les gestionnaires de connexions, adapter les chemins absolus des sources Excel au dossier `data` du dépôt local et vérifier les connexions SQL vers `DM_Ventes`. Le poste de test utilise `localhost\DS2` avec authentification Windows.
3. Vérifier la présence des quatre tables et des 365 dates de 2025 avant le chargement. Le script de création du membre 1 recrée les tables lorsqu’il est relancé.
4. Pour le débogage, régler `Run64BitRuntime` sur `False`. Au démarrage, le package vide successivement `Fact_Ventes`, `Dim_Client` et `Dim_Produit`, puis exécute les trois flux dans cet ordre.

| Flux | Classeur | Table | Lignes attendues |
|---|---|---|---:|
| Extraire Client | Client.xlsx | Dim_Client | 10 |
| Extraire Produit | Produit.xlsx | Dim_Produit | 8 |
| Extraire Ventes | Ventes.xlsx | Fact_Ventes | 65 |

## Automatiser avec SQL Server Agent

Générer la solution puis copier le fichier compilé `ETL_Ventes.ispac` dans `C:\SSIS`. Sur le poste de test, le job `Charge_DM_Ventes` s’exécute sur `localhost\DSDEV` (Developer Edition) et charge la base de l’instance `DS2` (Express Edition).

Pour recréer le job dans SSMS, ouvrir [Charge_DM_Ventes_Job.sql](Charge_DM_Ventes_Job.sql) sur l’instance qui héberge Agent. Adapter le propriétaire du job, le chemin du fichier ISPAC et celui de DTExec au poste cible avant d’exécuter le script. L’étape CmdExec utilise le DTExec **32 bits** du dossier `130\DTS\Binn`. Le compte d’exécution doit pouvoir lire le projet compilé et les trois classeurs, se connecter à la base et effectuer le chargement.

La planification exportée prévoit une exécution à **15 h**. Pour vérifier le déploiement, démarrer le job manuellement, consulter son historique puis contrôler les effectifs dans la base cible. Sur le poste de test, l’étape a réussi (code de sortie 0) et le contrôle a donné 10 clients, 8 produits, 65 ventes et 365 dates.
