-- 1. Afficher tous les adhérents actifs.
SELECT *
FROM adherents
WHERE statut = 'actif'
ORDER BY nom ASC;

-- 2. Afficher les 5 premiers adhérents.
SELECT *
FROM adherents
ORDER BY nom ASC
LIMIT 5;

-- 3. Afficher les prêts avec le nom de chaque adhérent.
SELECT
    p.id_pret,
    a.nom,
    a.prenom,
    p.date_sortie,
    p.date_retour_prevue
FROM prets p
INNER JOIN adherents a
ON p.id_adherent = a.id_adherent;

-- 4. Afficher tous les ouvrages avec leurs prêts éventuels.
SELECT
    o.titre,
    p.id_pret,
    p.date_sortie
FROM ouvrages o
LEFT JOIN prets p
ON o.id_ouvrage = p.id_ouvrage;

-- 5. Compter le nombre de prêts pour chaque adhérent.
SELECT
    a.nom,
    a.prenom,
    COUNT(p.id_pret) AS nombre_pret
    FROM adherents a
    LEFT JOIN prets p
    ON a.id_adherent = p.id_adherent
    GROUP BY a.id_adherent, a.nom, a.prenom


-- 6. Afficher les adhérents ayant effectué plus d'un prêt.
SELECT
    a.nom,
    a.prenom,
    COUNT(p.id_pret) AS nombre_pret
    FROM adherents a
    INNER JOIN prets p
    ON a.id_adherent = p.id_adherent
    GROUP BY a.id_adherent, a.nom, a.prenom
    HAVING COUNT(p.id_pret) > 1;
