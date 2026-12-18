USE skillnest;
--Afficher tout le catalogue
SELECT * FROM courses;


--Afficher uniquement le titre, le formateur et le prix

SELECT titre,formateur,prix
FROM courses;

--Afficher les cours publiés et gratuits
SELECT * FROM courses 
where status = 'publie' AND prix = 0;

 --Afficher les cours débutants en français
SELECT * FROM courses
WHERE niveau = 'debutant' AND langue = 'fr';

-- Afficher les cours entre 100 et 300 DH
SELECT * FROM courses
WHERE prix BETWEEN 100 AND 300;

--- Rechercher les cours contenant JavaScript
SELECT * FROM courses
WHERE titre LIKE '%JavaScript%' ;

--- Afficher les cours en arabe ou en anglais
SELECT * FROM courses
WHERE langue in ('ar','en');


-- Trier les cours du plus récent au plus ancien
SELECT * FROM courses
ORDER BY publication_date DESC;

-- Top 5 des cours les mieux notés
SELECT * FROM courses
ORDER BY rating DESC
LIMIT 5;



-- liste des formateurs sans doublon et les cours sans note,
SELECT DISTINCT formateur, rating
FROM courses
WHERE rating IS NULL;



--nombre des cours publies
SELECT COUNT(*) AS nbre_cours_publies
from courses
where status = 'publie';





--moyen de prix des cours payants
SELECT ROUND(AVG(PRIX), 2) AS prix_moyen
FROM courses
where prix >0;


--prix maximaux
SELECT MAX(prix) as prix_max
from courses
where prix > 0;


--prix minimal
SELECT MIN(prix)as prix_min
from courses
where prix > 0;


--la somme de prix 
SELECT SUM(prix * enrolled) AS chifre_affaire
FROM courses
where status = 'publie';




-- Total des inscrits
SELECT SUM(enrolled) AS total_inscrits
FROM courses
WHERE status = 'publie';



--nbre de coure par niveau
SELECT niveau, COUNT(*) AS nbre_cours
FROM courses
GROUP BY niveau;


-- inscrits par formateur du plus au moins suivi,
SELECT formateur, SUM(enrolled) AS total_inscrits
FROM courses
GROUP BY formateur
ORDER BY total_inscrits DESC;



-- formateurs ayant publié au moins 3 cours
SELECT formateur , COUNT(*) AS nbre_cours
FROM courses
WHERE status = 'publie'
GROUP BY formateur
HAVING COUNT(*) >= 3;
