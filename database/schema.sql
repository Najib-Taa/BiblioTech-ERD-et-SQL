CREATE TABLE IF NOT EXISTS adherents (
    -- Identifiant unique généré automatiquement pour chaque adhérent.
    id_adherent INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- Le nom de l'adhérent est obligatoire.
    nom VARCHAR(100) NOT NULL,
    -- Le prénom de l'adhérent est obligatoire.
    prenom VARCHAR(100) NOT NULL,
    -- L'adresse email doit être obligatoire et unique pour chaque adhérent.
    email VARCHAR(150) NOT NULL UNIQUE,
    -- Le numéro de téléphone de l'adhérent est obligatoire.
    telephone VARCHAR(20) NOT NULL,
    -- La date d'inscription est la date du jour par défaut.
    date_inscription DATE DEFAULT CURRENT_DATE,
    -- Le statut est actif par défaut et doit être actif ou suspendu.
    statut VARCHAR(20) DEFAULT 'actif' CHECK (statut IN ('actif', 'suspendu'))
);

CREATE TABLE IF NOT EXISTS ouvrages (
    -- Identifiant unique généré automatiquement pour chaque ouvrage.
    id_ouvrage INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- Le titre de l'ouvrage est obligatoire.
    titre VARCHAR(255) NOT NULL,
    -- Le nom de l'auteur est obligatoire.
    auteur VARCHAR(150) NOT NULL,
    -- Chaque ouvrage doit avoir un ISBN obligatoire et unique.
    isbn VARCHAR(20) NOT NULL UNIQUE,
    -- L'année de publication doit être supérieure à zéro si elle est renseignée.
    annee_publication SMALLINT CHECK (annee_publication > 0),
    -- Le nombre d'exemplaires est obligatoire, vaut 1 par défaut et ne peut pas être négatif.
    nombre_exemplaires INT NOT NULL DEFAULT 1 CHECK(nombre_exemplaires >= 0)
);

CREATE TABLE IF NOT EXISTS categories (
    -- Identifiant unique généré automatiquement pour chaque catégorie.
    id_categorie INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- Le libellé de chaque catégorie est obligatoire et unique.
    libelle VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS prets (
    -- Identifiant unique généré automatiquement pour chaque prêt.
    id_pret INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- La date de sortie du prêt est obligatoire.
    date_sortie DATE NOT NULL,
    -- La date de retour prévue doit être égale ou postérieure à la date de sortie.
    date_retour_prevue DATE NOT NULL CHECK (date_retour_prevue >= date_sortie),
    -- La date de retour réelle doit être égale ou postérieure à la date de sortie.
    date_retour_reelle DATE CHECK (date_retour_reelle IS NULL OR date_retour_reelle >= date_sortie),
    -- Identifiant de l'adhérent qui effectue le prêt.
    id_adherent INT NOT NULL,
    -- Identifiant de l'ouvrage concerné par le prêt.
    id_ouvrage INT NOT NULL,
    -- Empêche la suppression d'un adhérent ayant des prêts enregistrés.
    FOREIGN KEY (id_adherent) REFERENCES adherents(id_adherent) ON DELETE RESTRICT,
    -- Empêche la suppression d'un ouvrage ayant des prêts enregistrés.
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrage) ON DELETE RESTRICT
);

-- Table de liaison entre les ouvrages et les catégories.
CREATE TABLE IF NOT EXISTS ouvrage_categorie (
    -- Identifie l'ouvrage associé à une catégorie.
    id_ouvrage INT,
    -- Identifie la catégorie associée à un ouvrage.
    id_categorie INT,
    -- Clé primaire composée qui empêche les associations en double.
    PRIMARY KEY (id_ouvrage, id_categorie),
    -- Supprime automatiquement les associations lorsqu'un ouvrage est supprimé.
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrage) ON DELETE CASCADE,
    -- Supprime automatiquement les associations lorsqu'une catégorie est supprimée.
    FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie) ON DELETE CASCADE
);

