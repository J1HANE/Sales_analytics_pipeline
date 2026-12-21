/* =====================================================================
   Projet Power BI - Partie 1 : Création du datamart DM_Ventes
   Membre 1 - à exécuter dans SSMS (Ctrl+E / F5), en une seule fois.
   Le script peut être relancé : il supprime et recrée les tables.
   ===================================================================== */

-- 1. Créer la base DM_Ventes
IF DB_ID(N'DM_Ventes') IS NULL
    CREATE DATABASE DM_Ventes;
GO

USE DM_Ventes;
GO

-- (Relance) supprimer d'abord la table de faits, puis les dimensions
DROP TABLE IF EXISTS dbo.Fact_Ventes;
DROP TABLE IF EXISTS dbo.Dim_Client;
DROP TABLE IF EXISTS dbo.Dim_Produit;
DROP TABLE IF EXISTS dbo.Dim_Date;
GO

-- 2. Tables du datamart (schéma en étoile) : dimensions d'abord
CREATE TABLE dbo.Dim_Client (
    ID_Client   nvarchar(20)  NOT NULL CONSTRAINT PK_Dim_Client PRIMARY KEY,
    Nom_Client  nvarchar(100) NOT NULL,
    Ville       nvarchar(100) NULL,
    Region      nvarchar(100) NULL,
    Segment     nvarchar(50)  NULL
);

CREATE TABLE dbo.Dim_Produit (
    ID_Produit    nvarchar(20)  NOT NULL CONSTRAINT PK_Dim_Produit PRIMARY KEY,
    Nom_Produit   nvarchar(100) NOT NULL,
    Categorie     nvarchar(50)  NULL,
    Prix_Unitaire decimal(19,4) NOT NULL,
    Cout_Unitaire decimal(19,4) NOT NULL
);

CREATE TABLE dbo.Dim_Date (
    [Date]     date         NOT NULL CONSTRAINT PK_Dim_Date PRIMARY KEY,
    Annee      int          NOT NULL,
    MoisNum    int          NOT NULL,
    Mois       nvarchar(20) NOT NULL,
    Trimestre  nvarchar(2)  NOT NULL
);

CREATE TABLE dbo.Fact_Ventes (
    ID_Vente   nvarchar(20) NOT NULL CONSTRAINT PK_Fact_Ventes PRIMARY KEY,
    Date_Vente date         NOT NULL CONSTRAINT FK_Fact_Date    REFERENCES dbo.Dim_Date([Date]),
    ID_Client  nvarchar(20) NOT NULL CONSTRAINT FK_Fact_Client  REFERENCES dbo.Dim_Client(ID_Client),
    ID_Produit nvarchar(20) NOT NULL CONSTRAINT FK_Fact_Produit REFERENCES dbo.Dim_Produit(ID_Produit),
    Quantite   int          NOT NULL,
    Remise     decimal(5,4) NOT NULL
);
GO

-- 3. Remplir la dimension Date (année 2025)
WITH jours AS (
    SELECT CAST('2025-01-01' AS date) AS dt
    UNION ALL
    SELECT DATEADD(DAY, 1, dt) FROM jours WHERE dt < '2025-12-31'
)
INSERT INTO dbo.Dim_Date ([Date], Annee, MoisNum, Mois, Trimestre)
SELECT dt,
       YEAR(dt),
       MONTH(dt),
       FORMAT(dt, 'MMMM', 'fr-FR'),
       'T' + CAST(DATEPART(QUARTER, dt) AS varchar(1))
FROM jours
OPTION (MAXRECURSION 400);
GO

-- Vérifications
SELECT COUNT(*) AS Nb_Jours FROM dbo.Dim_Date;          -- doit renvoyer 365
SELECT TOP 5 * FROM dbo.Dim_Date ORDER BY [Date];
SELECT name AS Tables_Creees FROM sys.tables ORDER BY name;  -- 4 tables
