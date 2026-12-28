# Partie 2 — Chargement des ventes avec SSIS

Le package [Charge_DM_Ventes.dtsx](ETL_Ventes_2019/Charge_DM_Ventes.dtsx) charge les classeurs Excel du dossier [data](../data/) dans le datamart `DM_Ventes`. La version testée utilise Visual Studio 2019 avec l’extension Integration Services Projects et le pilote Excel ACE 32 bits disponible sur le poste. Le cahier des charges prévoit Visual Studio 2022.

## Exécuter le package

1. Ouvrir [la solution](ETL_Ventes_2019/ETL_Ventes_2019.sln) dans Visual Studio 2019. La cible du projet est SQL Server 2022.
2. Dans **Project.params**, renseigner les deux paramètres du projet pour le poste local (voir [Paramètres du projet](#paramètres-du-projet)). Les connexions SQL et Excel sont construites à partir de ces paramètres : il n’y a plus de chemin à modifier dans les gestionnaires de connexions. L’authentification Windows est utilisée.
3. Vérifier la présence des quatre tables et des 365 dates de 2025 avant le chargement. Le script de création du membre 1 recrée les tables lorsqu’il est relancé.
4. Pour le débogage, régler `Run64BitRuntime` sur `False`. Au démarrage, le package vide successivement `Fact_Ventes`, `Dim_Client` et `Dim_Produit`, puis exécute les trois flux dans cet ordre.

| Flux | Classeur | Table | Lignes attendues |
|---|---|---|---:|
| Extraire Client | Client.xlsx | Dim_Client | 10 |
| Extraire Produit | Produit.xlsx | Dim_Produit | 8 |
| Extraire Ventes | Ventes.xlsx | Fact_Ventes | 65 |

## Paramètres du projet

| Paramètre | Rôle | Exemple |
|---|---|---|
| `ServerName` | Instance SQL Server qui héberge `DM_Ventes` | `localhost\NAMOS` |
| `DataFolder` | Dossier contenant `Client.xlsx`, `Produit.xlsx` et `Ventes.xlsx`, sans `\` final | `C:\...\Sales_analytics_pipeline\data` |

Les valeurs enregistrées dans `Project.params` sont celles d’un poste de l’équipe : chacun les adapte au sien. Pour une exécution en ligne de commande à partir du fichier `.ispac`, elles se remplacent avec `/Set` (l’option `/Par` n’est acceptée qu’avec `/ISServer`) :

```
DTExec /Project "C:\SSIS\ETL_Ventes.ispac" /Package "Charge_DM_Ventes.dtsx" ^
  /Set "\Package.Variables[$Project::ServerName]";"localhost\NAMOS" ^
  /Set "\Package.Variables[$Project::DataFolder]";"C:\chemin\vers\data"
```

## Automatiser avec SQL Server Agent

Générer la solution puis copier le fichier compilé `ETL_Ventes.ispac` dans `C:\SSIS`. Sur le poste de test, le job `Charge_DM_Ventes` s’exécute sur `localhost\DSDEV` (Developer Edition) et charge la base de l’instance `DS2` (Express Edition).

Pour recréer le job dans SSMS, ouvrir [Charge_DM_Ventes_Job.sql](Charge_DM_Ventes_Job.sql) sur l’instance qui héberge Agent. Adapter le propriétaire du job, le chemin du fichier ISPAC, celui de DTExec et les deux valeurs `/Set` (`ServerName`, `DataFolder`) au poste cible avant d’exécuter le script. L’étape CmdExec utilise le DTExec **32 bits** du dossier `130\DTS\Binn`. Le compte d’exécution doit pouvoir lire le projet compilé et les trois classeurs, se connecter à la base et effectuer le chargement.

La planification exportée prévoit une exécution à **15 h**. Pour vérifier le déploiement, démarrer le job manuellement, consulter son historique puis contrôler les effectifs dans la base cible. Sur le poste de test, l’étape a réussi (code de sortie 0) et le contrôle a donné 10 clients, 8 produits, 65 ventes et 365 dates.
