# Parties 3 à 6 — Power BI

| Partie | Contenu | Responsable |
|--------|---------|-------------|
| 3 — Import | Connexion SQL Server → base `DM_Ventes`, tables `Dim_Client`, `Dim_Produit`, `Fact_Ventes` | Membre 1 |
| 4 — Modélisation | Table `Calendrier` (DAX), relations en étoile vers `Ventes` | Membre 1 |
| 5 — Mesures DAX | CA, Coût total, Marge, Taux de marge, Nb ventes, etc. | Membre 3 |
| 6 — Rapports | Page 1 « Vue d'ensemble » + Page 2 « Détails » → `Atelier_Ventes.pbix` | Membre 1 (P1) / Membre 3 (P2) |

## À livrer dans ce dossier

- `Atelier_Ventes.pbix` — rapport final (modèle + les 2 pages)
- Mesures DAX documentées : [`Mesures.dax`](Mesures.dax) (table Calendrier, 12 mesures, requêtes de contrôle)

## Ordre conseillé

1. Exécuter `sql-server/01_Creer_DM_Ventes.sql` (+ `02_Donnees_Test_OPTIONNEL.sql` si SSIS pas prêt).
2. Partie 3 : import des 3 tables dans Power BI Desktop.
3. Partie 4 : créer la table `Calendrier`, marquer `Date` comme table de dates, créer les 3 relations.
4. Partie 5 : créer les mesures DAX dans l'ordre de la spec.
5. Partie 6 : pages « Vue d'ensemble » et « Détails », publication.
