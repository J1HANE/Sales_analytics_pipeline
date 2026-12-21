/* =====================================================================
   OPTIONNEL - Données de test pour commencer Power BI sans attendre SSIS.
   Contenu identique aux fichiers Client.xlsx, Produit.xlsx, Ventes.xlsx.
   À exécuter APRÈS 01_Creer_DM_Ventes.sql.
   IMPORTANT : quand le Membre 2 lance le package SSIS, il faut d'abord
   vider les tables (bloc DELETE ci-dessous), sinon erreur de clé primaire
   (doublons). Conseil : ajouter ce DELETE dans une "Tâche d'exécution SQL"
   au début du package SSIS.
   ===================================================================== */
USE DM_Ventes;
GO

-- Vider (ordre : faits puis dimensions). Ne touche pas à Dim_Date.
DELETE FROM dbo.Fact_Ventes;
DELETE FROM dbo.Dim_Client;
DELETE FROM dbo.Dim_Produit;
GO

INSERT INTO dbo.Dim_Client (ID_Client, Nom_Client, Ville, Region, Segment) VALUES
(N'C001', N'Société Atlas', N'Casablanca', N'Centre', N'Entreprise'),
(N'C002', N'Rif Distribution', N'Tanger', N'Nord', N'Entreprise'),
(N'C003', N'Amina Benali', N'Tétouan', N'Nord', N'Particulier'),
(N'C004', N'Souss Services', N'Agadir', N'Sud', N'PME'),
(N'C005', N'Youssef Alaoui', N'Rabat', N'Centre', N'Particulier'),
(N'C006', N'Oriental Tech', N'Oujda', N'Est', N'PME'),
(N'C007', N'Marrakech Digital', N'Marrakech', N'Sud', N'PME'),
(N'C008', N'Salma Idrissi', N'Fès', N'Centre', N'Particulier'),
(N'C009', N'Détroit Logistique', N'Tanger', N'Nord', N'Entreprise'),
(N'C010', N'Karim Tazi', N'Casablanca', N'Centre', N'Particulier');

INSERT INTO dbo.Dim_Produit (ID_Produit, Nom_Produit, Categorie, Prix_Unitaire, Cout_Unitaire) VALUES
(N'P01', N'PC Portable', N'Informatique', 6500, 5200),
(N'P02', N'Écran 24 pouces', N'Informatique', 1400, 1050),
(N'P03', N'Clavier', N'Accessoires', 200, 120),
(N'P04', N'Souris', N'Accessoires', 120, 70),
(N'P05', N'Casque audio', N'Accessoires', 350, 220),
(N'P06', N'Imprimante', N'Bureautique', 1800, 1350),
(N'P07', N'Scanner', N'Bureautique', 1500, 1100),
(N'P08', N'Disque SSD 1 To', N'Informatique', 800, 580);

INSERT INTO dbo.Fact_Ventes (ID_Vente, Date_Vente, ID_Client, ID_Produit, Quantite, Remise) VALUES
(N'V001', '2025-01-02', N'C009', N'P07', 6, 0.05),
(N'V002', '2025-01-05', N'C010', N'P08', 6, 0),
(N'V003', '2025-01-11', N'C004', N'P03', 4, 0),
(N'V004', '2025-01-13', N'C010', N'P05', 8, 0),
(N'V005', '2025-01-21', N'C008', N'P05', 2, 0),
(N'V006', '2025-02-03', N'C009', N'P07', 3, 0),
(N'V007', '2025-02-04', N'C003', N'P08', 7, 0),
(N'V008', '2025-02-12', N'C002', N'P06', 6, 0),
(N'V009', '2025-02-18', N'C010', N'P08', 8, 0),
(N'V010', '2025-02-27', N'C002', N'P05', 8, 0),
(N'V011', '2025-03-02', N'C001', N'P05', 8, 0),
(N'V012', '2025-03-03', N'C007', N'P06', 1, 0.05),
(N'V013', '2025-03-07', N'C006', N'P03', 2, 0.05),
(N'V014', '2025-03-17', N'C001', N'P04', 5, 0),
(N'V015', '2025-03-19', N'C004', N'P07', 7, 0.05),
(N'V016', '2025-04-02', N'C002', N'P03', 8, 0.05),
(N'V017', '2025-04-03', N'C009', N'P05', 3, 0.05),
(N'V018', '2025-04-08', N'C009', N'P05', 7, 0),
(N'V019', '2025-04-14', N'C007', N'P04', 3, 0),
(N'V020', '2025-04-18', N'C003', N'P03', 4, 0),
(N'V021', '2025-05-04', N'C001', N'P08', 3, 0),
(N'V022', '2025-05-08', N'C005', N'P01', 3, 0.05),
(N'V023', '2025-05-19', N'C009', N'P06', 6, 0),
(N'V024', '2025-05-21', N'C009', N'P01', 8, 0.1),
(N'V025', '2025-05-27', N'C007', N'P07', 7, 0.05),
(N'V026', '2025-06-02', N'C002', N'P08', 7, 0),
(N'V027', '2025-06-08', N'C004', N'P02', 4, 0.05),
(N'V028', '2025-06-13', N'C003', N'P02', 6, 0.1),
(N'V029', '2025-06-19', N'C001', N'P02', 1, 0.1),
(N'V030', '2025-06-21', N'C003', N'P02', 6, 0.1),
(N'V031', '2025-07-02', N'C001', N'P02', 4, 0.1),
(N'V032', '2025-07-05', N'C007', N'P03', 5, 0),
(N'V033', '2025-07-10', N'C010', N'P06', 8, 0),
(N'V034', '2025-07-18', N'C002', N'P08', 8, 0.05),
(N'V035', '2025-07-28', N'C008', N'P05', 2, 0),
(N'V036', '2025-08-04', N'C002', N'P06', 5, 0.05),
(N'V037', '2025-08-05', N'C003', N'P01', 4, 0.1),
(N'V038', '2025-08-14', N'C006', N'P03', 1, 0.1),
(N'V039', '2025-08-18', N'C005', N'P02', 5, 0.1),
(N'V040', '2025-08-19', N'C006', N'P03', 6, 0),
(N'V041', '2025-09-06', N'C009', N'P06', 4, 0.1),
(N'V042', '2025-09-10', N'C004', N'P04', 7, 0),
(N'V043', '2025-09-18', N'C004', N'P08', 6, 0),
(N'V044', '2025-09-22', N'C001', N'P05', 8, 0),
(N'V045', '2025-09-27', N'C004', N'P06', 8, 0),
(N'V046', '2025-10-04', N'C006', N'P02', 4, 0),
(N'V047', '2025-10-07', N'C004', N'P08', 4, 0),
(N'V048', '2025-10-12', N'C004', N'P08', 1, 0.05),
(N'V049', '2025-10-19', N'C006', N'P02', 2, 0.05),
(N'V050', '2025-10-21', N'C004', N'P08', 3, 0.05),
(N'V051', '2025-11-03', N'C006', N'P02', 7, 0.05),
(N'V052', '2025-11-04', N'C007', N'P02', 3, 0),
(N'V053', '2025-11-18', N'C003', N'P01', 3, 0.1),
(N'V054', '2025-11-19', N'C008', N'P03', 8, 0),
(N'V055', '2025-11-23', N'C003', N'P03', 1, 0),
(N'V056', '2025-12-02', N'C002', N'P03', 7, 0),
(N'V057', '2025-12-07', N'C004', N'P01', 5, 0),
(N'V058', '2025-12-16', N'C005', N'P04', 6, 0),
(N'V059', '2025-12-20', N'C009', N'P07', 3, 0),
(N'V060', '2025-12-22', N'C006', N'P08', 7, 0.1),
(N'V061', '2025-12-07', N'C004', N'P01', 5, 0),
(N'V062', '2025-12-16', N'C005', N'P04', 6, 0),
(N'V063', '2025-12-20', N'C009', N'P07', 3, 0),
(N'V064', '2025-12-22', N'C006', N'P08', 7, 0.1),
(N'V065', '2025-11-18', N'C003', N'P01', 3, 0.1);
GO

-- Vérifications : 10 clients, 8 produits, 65 ventes
SELECT (SELECT COUNT(*) FROM dbo.Dim_Client)  AS Clients,
       (SELECT COUNT(*) FROM dbo.Dim_Produit) AS Produits,
       (SELECT COUNT(*) FROM dbo.Fact_Ventes) AS Ventes;

-- Contrôle rapide du CA total (doit être égal à la carte CA dans Power BI)
SELECT SUM(v.Quantite * p.Prix_Unitaire * (1 - v.Remise)) AS CA_Total
FROM dbo.Fact_Ventes v JOIN dbo.Dim_Produit p ON p.ID_Produit = v.ID_Produit;
