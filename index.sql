
-- Création de la base de données

CREATE TABLE categories(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) UNIQUE NOT NULL,
    descriptione VARCHAR(100) NOT NULL);
    

CREATE TABLE articles(
    id INT AUTO_INCREMENT PRIMARY KEY,
    reference VARCHAR(100) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    descriptione VARCHAR(100) NOT NULL,
    prix_unitaire INT NOT NULL CHECK (prix_unitaire >= 0),
    quantite_en_stock INT NOT NULL CHECK (quantite_en_stock >= 0),
    date_de_creation DATE,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
);


-- Insertion d'un jeu de données
INSERT INTO categories (id, nom, descriptione) VALUES
(1, 'Informatique', 'Materiel et accessoires informatiques'),
(2, 'Mobilier', 'Meubles et equipements de bureau'),
(3, 'Fournitures', 'Fournitures scolaires et de bureau'),
(4, 'Electronique', 'Appareils et equipements electroniques'),
(5, 'Reseau', 'Equipements de connexion reseau');




INSERT INTO articles(
    id,
    reference,
    nom,
    descriptione,
    prix_unitaire,
    quantite_en_stock,
    date_de_creation,
    categorie_id
) VALUES
(1, 'INF001', 'Ordinateur portable', 'PC portable HP', 6500.00, 10, '2026-01-10', 1),
(2, 'INF002', 'Clavier', 'Clavier mecanique', 350.00, 25, '2026-01-12', 1),
(3, 'INF003', 'Souris', 'Souris sans fil', 120.00, 0, '2026-01-15', 1),
(4, 'INF004', 'Ecran', 'Ecran 24 pouces', 1800.00, 8, '2026-01-18', 1),
(5, 'INF005', 'Disque dur', 'Disque dur externe 1 To', 750.00, 15, '2026-01-20', 1),

(6, 'MOB001', 'Bureau', 'Bureau en bois', 2200.00, 5, '2026-02-01', 2),
(7, 'MOB002', 'Chaise', 'Chaise de bureau', 850.00, 12, '2026-02-03', 2),
(8, 'MOB003', 'Armoire', 'Armoire metallique', 3000.00, 0, '2026-02-05', 2),
(9, 'MOB004', 'Table', 'Table de reunion', 4500.00, 3, '2026-02-08', 2),
(10, 'MOB005', 'Etagere', 'Etagere de rangement', 950.00, 20, '2026-02-10', 2),

(11, 'FOU001', 'Cahier', 'Cahier 100 pages', 15.00, 100, '2026-03-01', 3),
(12, 'FOU002', 'Stylo', 'Stylo a bille bleu', 5.00, 200, '2026-03-02', 3),
(13, 'FOU003', 'Classeur', 'Classeur A4', 25.00, 50, '2026-03-04', 3),
(14, 'FOU004', 'Ramette papier', 'Papier A4 500 feuilles', 65.00, 0, '2026-03-06', 3),
(15, 'FOU005', 'Agrafeuse', 'Agrafeuse de bureau', 45.00, 30, '2026-03-08', 3),

(16, 'ELE001', 'Imprimante', 'Imprimante multifonction', 1700.00, 7, '2026-04-01', 4),
(17, 'ELE002', 'Scanner', 'Scanner professionnel', 2300.00, 2, '2026-04-03', 4),
(18, 'ELE003', 'Projecteur', 'Videoprojecteur HD', 3800.00, 0, '2026-04-05', 4),
(19, 'ELE004', 'Webcam', 'Webcam Full HD', 450.00, 18, '2026-04-07', 4),
(20, 'ELE005', 'Casque audio', 'Casque avec microphone', 280.00, 35, '2026-04-09', 4);


-- Ajouter une nouvelle catégorie
INSERT INTO categories (id, nom, descriptione) VALUES(6, 'internet', 'conected to internet');

-- Consulter les informations d'une catégorie par son identifiant.
SELECT * FROM categories WHERE id = 3;

-- Modifier le nom et la description d'une catégorie.
UPDATE categories SET nom = 'Jardinage', descriptione = 'Outils et équipements destinés à lentretien des jardins et des plantes' WHERE id = 6;

-- Supprimer une catégorie ne contenant aucun article.
SELECT * FROM categories WHERE NOT EXISTS( SELECT * FROM articles WHERE articles.categorie_id = categories.id);
DELETE FROM categories WHERE id = 6;




-- Ajouter un nouvel article en l'associant à une catégorie existante.
INSERT INTO articles(
    id,
    reference,
    nom,
    descriptione,
    prix_unitaire,
    quantite_en_stock,
    date_de_creation,
    categorie_id
) VALUES(21, 'ART018', 'Machine à lave', 'Appareil électroménager ', 3800.00, 5, '2026-04-10', 3);

-- Consulter les informations d'un article par son identifiant.
SELECT * FROM articles WHERE id = 8;

-- Modifier les informations, le prix, la quantité ou la catégorie d'un article.
UPDATE articles SET prix_unitaire = 789.00, quantite_en_stock = 10 WHERE id = 16;

-- Supprimer un article à partir de son identifiant
DELETE FROM articles WHERE id = 11;

-- Afficher tous les articles avec le nom de leur catégorie.
SELECT categories.nom AS categorie, articles.id , articles.reference, articles.nom, articles.descriptione,articles.prix_unitaire, articles.quantite_en_stock, articles.date_de_creation, articles.categorie_id     FROM categories INNER JOIN articles WHERE  categories.id = articles.categorie_id;
 
-- Afficher les articles appartenant à une catégorie donnée.
SELECT * FROM articles WHERE articles.categorie_id = 2;


-- Afficher les articles dont le prix est compris entre 100 et 500 DH.
SELECT * FROM articles WHERE articles.prix_unitaire BETWEEN 100 AND 500;

-- Afficher les articles en rupture de stock.
SELECT * FROM articles WHERE articles.quantite_en_stock = 0;


-- Afficher les articles dont le nom contient un mot-clé donné.
SELECT * FROM articles WHERE articles.nom LIKE 'C%';


-- Afficher les 5 articles les plus chers par ordre décroissant.
SELECT * FROM articles ORDER BY articles.prix_unitaire DESC LIMIT 5;


-- Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.
SELECT COUNT(articles.id)  FROM categories LEFT JOIN articles 
ON categories.id = articles.categorie_id GROUP BY categories.nom;


-- Afficher le prix moyen des articles pour chaque catégorie.
SELECT AVG(articles.prix_unitaire) FROM  categories LEFT JOIN articles ON categories.id = articles.categorie_id GROUP BY categories.nom ;


-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
SELECT SUM(articles.prix_unitaire * articles.quantite_en_stock) FROM  categories LEFT JOIN articles ON categories.id = articles.categorie_id GROUP BY categories.nom ;

-- Afficher les catégories contenant plus de 3 articles 
SELECT categories.nom, COUNT(articles.id) AS nbr FROM categories INNER JOIN articles ON categories.id = articles.categorie_id GROUP BY categories.id, categories.nom HAVING  nbr > 3;