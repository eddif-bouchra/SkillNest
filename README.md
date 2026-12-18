# SkillNest — Gestion de catalogue de cours en ligne




## 1. Présentation du projet

SkillNest est une base de données relationnelle destinée à la gestion d'un catalogue de formations en ligne.

Elle permet de gérer :
- Les catégories de formation.
- Les cours et leurs informations.
- Les formateurs.
- Les niveaux et les langues.
- Les prix, les notes et le nombre d'inscrits.
- Le statut et la date de publication des cours.




## 2. Technologies utilisées

- **SGBD :** MySQL 8.4
- **Conteneurisation :** Docker
- **Langage :** SQL
- **Environnement :** Terminal Linux
- **Versioning :** Git et GitHub



## 3. Structure de la base de données

La base de données s'appelle `skillnest` et contient deux tables.

### Table `categories`

| Champ | Type | Description |
|---|---|---|
| id | INT | Clé primaire, auto-incrémentée |
| nom | VARCHAR(40) | Nom unique et obligatoire |
| description | TEXT | Description de la catégorie |
| created_at | DATE | Date de création par défaut |

### Table `courses`

| Champ | Type | Description |
|---|---|---|
| id | INT | Clé primaire, auto-incrémentée |
| titre | VARCHAR(60) | Titre du cours |
| description | TEXT | Description du cours |
| formateur | VARCHAR(100) | Nom du formateur |
| niveau | ENUM | debutant, intermediaire, avance |
| langue | ENUM | fr, ar, en |
| duree | INT | Durée du cours |
| prix | DECIMAL(8,2) | Prix en DH |
| rating | DECIMAL(2,1) | Note entre 0 et 5 |
| enrolled | INT | Nombre d'inscrits |
| status | ENUM | brouillon, publie |
| publication_date | DATE | Date de publication |
| category_id | INT | Clé étrangère vers categories |



## 4. Relation entre les tables

La relation entre `categories` et `courses` est de type **1:N** :

- Une catégorie peut contenir plusieurs cours.
- Un cours appartient à une seule catégorie.

La clé étrangère `category_id` garantit cette relation.

## 5. Contraintes SQL

Les règles métier sont assurées par les contraintes suivantes :

- `PRIMARY KEY` : identifiant unique de chaque enregistrement.
- `FOREIGN KEY` : relation entre les deux tables.
- `NOT NULL` : champs obligatoires.
- `UNIQUE` : éviter les noms de catégories en double.
- `DEFAULT` : définir des valeurs par défaut.
- `CHECK` : contrôler les valeurs de durée, prix, note et inscriptions.
- `ON DELETE RESTRICT` : empêcher la suppression d'une catégorie liée à des cours.
- `ON UPDATE CASCADE` : mettre à jour automatiquement la clé étrangère si l'identifiant de la catégorie change.




## 6. Configuration Docker et MySQL

Le projet utilise un conteneur Docker nommé `skillnest-db`, basé sur l'image `mysql:8.4`.

### Vérifier Docker

```bash
docker --version
docker ps
```

### Démarrer le conteneur

```bash
sudo docker start skillnest-db
```

### Se connecter à MySQL

```bash
sudo docker exec -it skillnest-db mysql -u root -p
```

Après la connexion, saisir le mot de passe configuré pour MySQL.

## 7. Exécution des scripts SQL

Les scripts doivent être exécutés dans l'ordre suivant :

### Étape 1 : Création de la base et des tables

```bash
sudo docker exec -i skillnest-db mysql -u root -proot < schema.sql
```

### Étape 2 : Insertion des données

```bash
sudo docker exec -i skillnest-db mysql -u root -proot < seed.sql
```

### Étape 3 : Manipulation des données (CRUD)

```bash
sudo docker exec -i skillnest-db mysql -u root -proot < crud.sql
```

### Étape 4 : Exécution des requêtes de consultation

```bash
sudo docker exec -i skillnest-db mysql -u root -proot < queries.sql
```

**Remarque :** Le script `schema.sql` commence par `DROP DATABASE IF EXISTS`. Son exécution supprime et recrée la base de données. Les scripts doivent donc être exécutés dans l'ordre indiqué sur une base vide.

## 8. Fonctionnalités SQL réalisées

- Création des tables avec DDL.
- Insertion, modification et suppression avec DML.
- Consultation et filtrage des cours.
- Tri avec `ORDER BY` et limitation avec `LIMIT`.
- Fonctions d'agrégation : `COUNT`, `AVG`, `ROUND`, `MIN`, `MAX`, `SUM`.
- Regroupement avec `GROUP BY` et filtrage avec `HAVING`.
- Vérification des contraintes et gestion des erreurs attendues.

## 9. Auteur

Projet réalisé individuellement dans le cadre de la formation YouCode.
