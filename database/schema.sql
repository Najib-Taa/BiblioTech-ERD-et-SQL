CREATE DATABASE BIBLIOTECH;
USE BIBLIOTECH;

CREATE TABLE adherents (
    id_adherent INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telephone VARCHAR(20) NOT NULL,
    date_inscription DATE DEFAULT (CURRENT_DATE),
    statut VARCHAR(20) DEFAULT 'actif' CHECK (statut IN ('actif', 'suspendu'))
);

CREATE TABLE ouvrages (
    id_ouvrage INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(255) NOT NULL,
    auteur VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    annee_publication DATE SMALLINT,
    nombre_exemplaires INT
);


