INSERT INTO adherents (nom, prenom, email, telephone, statut)
VALUES
('Alaoui', 'Youssef', 'youssef.alaoui@gmail.com', '0612345678', 'actif'),
('Benali', 'Sara', 'sara.benali@gmail.com', '0623456789', 'actif'),
('Amrani', 'Hamza', 'hamza.amrani@gmail.com', '0634567890', 'actif'),
('Idrissi', 'Salma', 'salma.idrissi@gmail.com', '0645678901', 'actif'),
('Tazi', 'Omar', 'omar.tazi@gmail.com', '0656789012', 'actif'),
('Fassi', 'Lina', 'lina.fassi@gmail.com', '0667890123', 'actif'),
('Bennani', 'Adam', 'adam.bennani@gmail.com', '0678901234', 'suspendu'),
('Chraibi', 'Meryem', 'meryem.chraibi@gmail.com', '0689012345', 'actif'),
('El Mansouri', 'Anas', 'anas.mansouri@gmail.com', '0690123456', 'actif'),
('Tahiri', 'Nour', 'nour.tahiri@gmail.com', '0601234567', 'actif');  

INSERT INTO ouvrages (titre, auteur, isbn, annee_publication, nombre_exemplaires)
VALUES
('Le Petit Prince', 'Antoine de Saint-Exupery', '9780156012195', 1943, 5),
('L Etranger', 'Albert Camus', '9782070360024', 1942, 3),
('Les Miserables', 'Victor Hugo', '9782070409228', 1862, 4),
('L Alchimiste', 'Paulo Coelho', '9780061122415', 1988, 6),
('1984', 'George Orwell', '9780451524935', 1949, 4),
('Le Rouge et le Noir', 'Stendhal', '9782070412396', 1830, 2),
('Candide', 'Voltaire', '9782070368785', 1759, 3),
('Notre-Dame de Paris', 'Victor Hugo', '9782070417725', 1831, 2),
('La Peste', 'Albert Camus', '9782070360420', 1947, 4),
('Germinal', 'Emile Zola', '9782070416841', 1885, 3),
('Le Comte de Monte-Cristo', 'Alexandre Dumas', '9782070418425', 1844, 2),
('Madame Bovary', 'Gustave Flaubert', '9782070413119', 1857, 3),
('L Art de la guerre', 'Sun Tzu', '9781590302255', NULL, 2),
('Le Vieil Homme et la Mer', 'Ernest Hemingway', '9780684801223', 1952, 3),
('La Metamorphose', 'Franz Kafka', '9780553213690', 1915, 2),
('Les Fleurs du mal', 'Charles Baudelaire', '9782253007420', 1857, 3),
('Le Tour du monde en 80 jours', 'Jules Verne', '9782070361014', 1873, 4),
('Vingt mille lieues sous les mers', 'Jules Verne', '9782070361038', 1870, 2),
('Le Horla', 'Guy de Maupassant', '9782070413117', 1887, 3),
('Le Parfum', 'Patrick Suskind', '9782253044907', 1985, 4);

INSERT INTO categories (libelle, description)
VALUES
('Roman', 'Romans litteraires et classiques'),
('Science', 'Livres scientifiques et techniques'),
('Histoire', 'Livres sur les evenements historiques'),
('Philosophie', 'Livres de reflexion et de philosophie'),
('Litterature', 'Oeuvres litteraires et poetiques'),
('Developpement personnel', 'Livres pour ameliorer ses competences personnelles');

INSERT INTO ouvrage_categorie (id_ouvrage, id_categorie)
VALUES
(1, 1),
(1, 5),
(2, 1),
(2, 5),
(3, 1),
(3, 5),
(4, 1),
(4, 4),
(5, 1),
(5, 2),
(6, 1),
(6, 5),
(7, 1),
(7, 4),
(8, 1),
(8, 5),
(9, 1),
(10, 1),
(11, 1),
(11, 5),
(12, 1),
(12, 5),
(13, 4),
(14, 1),
(15, 1),
(16, 5),
(17, 1),
(17, 2),
(18, 1),
(18, 2),
(19, 1),
(19, 5),
(20, 1);

INSERT INTO prets (date_sortie, date_retour_prevue, date_retour_reelle, id_adherent, id_ouvrage) 
VALUES
('2026-10-01', '2026-10-15', '2026-10-12', 1, 1),
('2026-10-03', '2026-10-17', '2026-10-16', 2, 2),
('2026-10-05', '2026-10-19', NULL, 3, 3),
('2026-10-07', '2026-10-21', '2026-10-20', 4, 4),
('2026-10-09', '2026-10-23', NULL, 5, 5),
('2026-10-11', '2026-10-25', '2026-10-22', 6, 6),
('2026-10-13', '2026-10-27', NULL, 7, 7),
('2026-10-15', '2026-10-29', '2026-10-28', 8, 8),
('2026-10-17', '2026-10-31', NULL, 9, 9),
('2026-10-19', '2026-11-02', '2026-10-30', 10, 10),
('2026-10-21', '2026-11-04', NULL, 1, 11),
('2026-10-23', '2026-11-06', '2026-11-05', 2, 12),
('2026-10-25', '2026-11-08', NULL, 3, 13),
('2026-10-27', '2026-11-10', '2026-11-09', 4, 14),
('2026-10-29', '2026-11-12', NULL, 5, 15);