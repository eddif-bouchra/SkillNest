DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest 
CHARACTER  SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillnest;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(40) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)

);
