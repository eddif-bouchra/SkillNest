DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest 
CHARACTER  SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillnest;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(40) NOT NULL UNIQUE,
    description TEXT,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);
CREATE TABLE courses(
    id INT AUTO_INCREMENT  PRIMARY KEY,
    titre VARCHAR(60) NOT NULL,
    description TEXT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT('fr'),
    duree INT NOT NULL,
    CONSTRAINT chk_courses_duree CHECK (duree > 0),
    prix DECIMAL(8,2) NOT NULL DEFAULT (0),
    CONSTRAINT chk_courses_prix CHECK(prix >=0),
    rating DECIMAL(2,1),
    CONSTRAINT chk_courses_rating CHECK (rating IS NULL OR rating BETWEEN 0 AND 5),
    enrolled INT NOT NULL DEFAULT 0 ,
    CONSTRAINT chk_courses_enrolled CHECK (enrolled >= 0),
    status ENUM('brouillon','publie') NOT NULL DEFAULT('brouillon'),
    publication_date DATE NULL,
    category_id INT NOT NULL,
    CONSTRAINT fk_courses_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
       
);
