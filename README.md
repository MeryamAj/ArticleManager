# ArticleManager
# Gestion du Catalogue des Articles

## 1. Présentation du projet

Ce projet consiste à concevoir et créer une base de données relationnelle permettant de gérer le catalogue des articles d'une entreprise spécialisée dans la vente de produits.

L'objectif est de centraliser les informations des articles et des catégories, faciliter leur gestion et éviter les doublons et les erreurs de saisie.

## 2. Objectifs du projet

- Analyser les besoins de l'entreprise.
- Concevoir un modèle de données avec MERISE et ERD.
- Créer une base de données relationnelle avec MySQL.
- Gérer les articles et les catégories avec les opérations CRUD.
- Manipuler les données avec des requêtes SQL.
- Utiliser les jointures et les fonctions d'agrégation pour consulter les données et générer des statistiques.

## 3. Technologies utilisées

- **MySQL** : gestion de la base de données.
- **SQL** : création des tables et manipulation des données.

## 4. Structure de la base de données

La base de données contient deux tables principales :

### Table `categories`

| Attribut      | Type          |       Description          |
|---------------|---------------|----------------------------|
| id            | INT           |     Clé primaire           |
| nom           |VARCHAR(50)    | Nom unique de la catégorie |
| descriptione  | VARCHAR(100)  | Description de la catégorie|

### Table `articles`

| Attribut        | Type          | Description              |
|-----------------|---------------|--------------------------|
| id              | INT           | Clé primaire             |
| reference       | VARCHAR(100)  | Référence unique         |
| nom             | VARCHAR(100)  | Nom de l'article         |
| descriptione    | VARCHAR(100)  | Description de l'article |
| prix_unitaire   | INT           | Prix unitaire            |
|quantite_en_stock| INT           | Quantité disponible      |
|date_de_creation | DATE          | Date de création         |
| categorie_id    | INT           | Clé étrangère            |

### Relation entre les tables

- Une catégorie peut contenir zéro ou plusieurs articles.
- Un article appartient obligatoirement à une seule catégorie.

**Cardinalité :** Catégorie (1) — Article (0,N).

## 5. Contraintes d'intégrité

- PRIMARY KEY : garantir l'identification unique de chaque enregistrement.
- FOREIGN KEY : assurer la relation entre les articles et les catégories.
- UNIQUE : empêcher les références d'articles et les noms de catégories en double.
- NOT NULL : obliger la saisie des champs nécessaires.
- CHECK : empêcher les prix et les quantités négatifs.

## 6. Fonctionnalités réalisées

### Gestion des catégories (CRUD)
- Ajouter une catégorie.
- Consulter une catégorie par son identifiant.
- Modifier le nom et la description.
- Supprimer une catégorie vide.

### Gestion des articles (CRUD)
- Ajouter un article associé à une catégorie existante.
- Consulter un article par son identifiant.
- Modifier les informations d'un article.
- Supprimer un article par son identifiant.

### Requêtes SQL de consultation

1. Afficher tous les articles avec le nom de leur catégorie.
2. Afficher les articles d'une catégorie donnée.
3. Afficher les articles dont le prix est compris entre 100 et 500 DH.
4. Afficher les articles en rupture de stock.
5. Rechercher les articles par mot-clé.
6. Afficher les 5 articles les plus chers.
7. Compter les articles de chaque catégorie, y compris les catégories vides.
8. Calculer le prix moyen des articles par catégorie.
9. Calculer la valeur totale du stock par catégorie.
10. Afficher les catégories contenant plus de 3 articles.

## 7. Jeu de données

- 5 catégories initiales.
- 20 articles initiaux.
- Différents prix et quantités.
- Des articles en rupture de stock.
- Une catégorie sans article.

## 8. Installation et utilisation

1. Installer et démarrer MySQL.
2. Ouvrir MySQL Workbench ou phpMyAdmin.
3. Créer la base de données.
4. Exécuter les scripts SQL de création des tables.
5. Exécuter les scripts d'insertion des données.
6. Exécuter les requêtes SQL pour tester les fonctionnalités.