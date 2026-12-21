# Partie 2 — SSIS (Membre 2)

Responsable : **Membre 2**

## À livrer dans ce dossier

- Projet Visual Studio 2022 : `ETL_Ventes` (Integration Services Project)
- Package : `Charge_DM_Ventes.dtsx`
  - 3 Data Flow Tasks : « Extraire Client », « Extraire Produit », « Extraire Ventes »
  - Source : fichiers Excel dans `data/` (`Client.xlsx`, `Produit.xlsx`, `Ventes.xlsx`)
  - Destination : tables du datamart `DM_Ventes` (créées par `sql-server/01_Creer_DM_Ventes.sql`)
- Job SQL Server Agent : `Charge_DM_Ventes` pour automatiser l'exécution

## Points d'attention

- **Vider les tables avant chaque chargement** : ajouter une tâche d'exécution SQL avec
  `DELETE FROM dbo.Fact_Ventes; DELETE FROM dbo.Dim_Client; DELETE FROM dbo.Dim_Produit;`
  au début du package (voir `sql-server/02_Donnees_Test_OPTIONNEL.sql`). Sinon erreur de clé primaire en cas de doublons.
- Le chemin des fichiers Excel dans le package doit pointer vers `C:\Atelier_Ventes` (ou adapter selon la spec).

> En attendant le package SSIS, les données de test de `sql-server/02_Donnees_Test_OPTIONNEL.sql`
> permettent de remplir `DM_Ventes` pour avancer sur Power BI.
