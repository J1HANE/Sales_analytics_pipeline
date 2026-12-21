# Sales Analytics Pipeline

Projet Power BI — Analyse des ventes (annuel 2025).
Encadrant : Pr. Chrayah Mohamed — GI3, 2026-2027.

Spécification complète : [`docs/Projet_PowerBI_Ventes.pdf`](docs/Projet_PowerBI_Ventes.pdf)

## Structure du dépôt

```
├── docs/
│   └── Projet_PowerBI_Ventes.pdf   # Cahier des charges du projet
├── sql-server/                     # Partie 1 — Membre 1
│   ├── 01_Creer_DM_Ventes.sql      # Création du datamart DM_Ventes (schéma en étoile)
│   └── 02_Donnees_Test_OPTIONNEL.sql  # Données de test (équivalent des fichiers Excel)
├── data/                           # Fichiers Excel sources (Client, Produit, Ventes)
├── ssis/                           # Partie 2 — Membre 2 (package ETL_Ventes, Agent SQL)
├── powerbi/                        # Parties 3 à 6 — Import, modélisation, DAX, rapports
```

## Répartition des tâches

| Membre | Responsabilités |
|--------|-----------------|
| Membre 1 | Partie 1 — SQL Server (`sql-server/`), Parties 3-4 — import et modélisation Power BI, Page 1 « Vue d'ensemble » |
| Membre 2 | Partie 2 — SSIS, imports Excel, SQL Server Agent (`ssis/`) |
| Membre 3 | Partie 5 — mesures DAX, Page 2 « Détails », mise en forme finale et publication |
| Tous    | Tests finaux et préparation de la présentation |

## Prérequis

- SQL Server + SQL Server Management Studio (SSMS)
- Visual Studio 2022 avec SSDT / Integration Services (Membre 2)
- Power BI Desktop (Membres 1 et 3)

## Partie 1 — Datamart SQL Server (Membre 1)

1. Ouvrir `sql-server/01_Creer_DM_Ventes.sql` dans SSMS et exécuter (Ctrl+E / F5).
   - Crée la base `DM_Ventes` et les tables `Dim_Client`, `Dim_Produit`, `Dim_Date`, `Fact_Ventes`.
   - Le script peut être relancé : il supprime et recrée les tables.
2. (Optionnel, pour commencer Power BI sans attendre SSIS) exécuter `sql-server/02_Donnees_Test_OPTIONNEL.sql`.
   - **Important** : quand le Membre 2 lance le package SSIS, il faut d'abord vider les tables
     (le script de test contient déjà les `DELETE` nécessaires) pour éviter les erreurs de clé primaire.

## Partie 2 — SSIS (Membre 2)

Voir [`ssis/README.md`](ssis/README.md).

## Parties 3 à 6 — Power BI

Voir [`powerbi/README.md`](powerbi/README.md).

Livrables attendus : `Atelier_Ventes.pbix` (modèle + 2 pages) publié sur le service Power BI.
