USE skillnest;
INSERT INTO categories (nom ,description)
VALUES
('Développement Web','Cours sur le dévevloppement)'),
('Data Science','Cours sur l\'analyse de données'),
('Design Graphique','Cours sur la conception graphique'),
('Marketing Digital','Cours sur le marketing en ligne'),
('Langues','Cours pour apprendre différentes langues'),
('Développement Mobile','Cours sur le développement d\'applications mobiles pour Android et iOS.'),
('Cybersécurité','Cours sur la sécurité informatique'),
('Intelligence Artificielle','Cours sur l\'IA'),
('Gestion de Projet','Cours sur la gestion de projet'),
('Photographie','Cours sur la photographie');

INSERT INTO courses (titre, description, formateur, niveau, langue, duree, prix, rating, enrolled, status, publication_date, category_id)
VALUES
('HTML', 'Cours complet sur le langage HTML', 'Bouchra Eddif', 'debutant', 'fr', 8, 0, 4.5, 100, 'publie', '2023-01-01', 1),
('CSS', 'Apprendre à styliser les pages web avec CSS', 'Ahmed Benali', 'debutant', 'fr', 10, 0, 4.5, 120, 'publie', '2025-01-10', 1),
('JavaScript', 'Maîtriser les bases de JavaScript', 'Sara Amrani', 'intermediaire', 'fr', 25, 150, 4.8, 250, 'publie', '2025-02-15', 1),
('PHP', 'Créer des applications web avec PHP', 'Youssef Karim', 'avance', 'fr', 30, 200, 4.6, 180, 'publie', '2025-03-20', 1),
('React JS', 'Développer des interfaces avec React', 'Nadia Fassi', 'intermediaire', 'en', 35, 250, 4.9, 300, 'brouillon', NULL, 1),
('Python Data Science', 'Introduction à Python pour analyser les données', 'Omar Alaoui', 'debutant', 'fr', 20, 120, 4.7, 200, 'publie', '2025-04-05', 2),
('SQL Analytics', 'Analyser les bases de données avec SQL', 'Salma Idrissi', 'intermediaire', 'en', 15, 100, 4.4, 150, 'publie', '2025-04-15', 2),
('Machine Learning', 'Introduction aux algorithmes de Machine Learning', 'Ahmed Benali', 'avance', 'en', 40, 300, 4.9, 350, 'publie', '2025-05-10', 2),
('Adobe Photoshop', 'Apprendre la retouche photo avec Photoshop', 'Sara Amrani', 'debutant', 'fr', 18, 130, 4.5, 90, 'publie', '2025-05-20', 3),
('Adobe Illustrator', 'Créer des illustrations professionnelles', 'Nadia Fassi', 'intermediaire', 'fr', 22, 180, 4.7, 140, 'brouillon', NULL, 3),
('SEO', 'Optimiser le référencement naturel des sites web', 'Youssef Karim', 'intermediaire', 'fr', 12, 100, 4.6, 160, 'publie', '2025-06-01', 4),
('Social Media Marketing', 'Gérer les réseaux sociaux pour les entreprises', 'Salma Idrissi', 'debutant', 'ar', 15, 0, 4.3, 110, 'publie', '2025-06-15', 4),
('English Basics', 'Apprendre les bases de la langue anglaise', 'Omar Alaoui', 'debutant', 'en', 20, 0, 4.8, 400, 'publie', '2025-07-01', 5),
('Français Professionnel', 'Améliorer son français dans le milieu professionnel', 'Nadia Fassi', 'intermediaire', 'fr', 25, 150, 4.5, 170, 'publie', '2025-07-10', 5),
('Flutter', 'Créer des applications mobiles avec Flutter', 'Ahmed Benali', 'intermediaire', 'fr', 30, 220, 4.7, 190, 'publie', '2025-08-01', 6),
('Introduction à la cybersécurité', 'Comprendre les principes de la sécurité informatique', 'Youssef Karim', 'debutant', 'ar', 16, 100, 4.6, 130, 'publie', '2025-08-15', 7),
('Introduction à l IA', 'Découvrir les concepts de l intelligence artificielle', 'Salma Idrissi', 'debutant', 'fr', 20, 180, 4.8, 210, 'publie', '2025-09-01', 8),
('Agile et Scrum', 'Apprendre les méthodes Agile et Scrum', 'Omar Alaoui', 'avance', 'fr', 18, 160, 4.5, 100, 'brouillon', NULL, 9),
('Photographie Débutant', 'Découvrir les techniques de photographie', 'Nadia Fassi', 'debutant', 'fr', 12, 0, 4.4, 80, 'publie', '2025-10-01', 10),
('Node.js', 'Créer des applications backend avec Node.js', 'Mehdi Tazi', 'intermediaire', 'fr', 25, 180, 4.6, 140, 'publie', '2025-10-15', 1),
('Excel avancé', 'Maîtriser les fonctions avancées et les tableaux croisés dynamiques', 'Mehdi Tazi', 'debutant', 'fr', 12, 0, 4.5, 95, 'publie', '2025-11-01', 2),
('UI UX Design', 'Apprendre les principes du design UX et UI', 'Mehdi Tazi', 'intermediaire', 'fr', 20, 200, 4.8, 160, 'publie', '2025-11-10', 3),
('Community Management', 'Gérer et développer une communauté sur les réseaux sociaux', 'Mehdi Tazi', 'avance', 'ar', 15, 120, NULL, 80, 'brouillon', NULL, 4),
('Espagnol Débutant', 'Apprendre les bases de la langue espagnole', 'Mehdi Tazi', 'debutant', 'en', 18, 0, 4.7, 130, 'publie', '2025-12-01', 5),
('Kotlin Android', 'Développer des applications Android avec Kotlin', 'Mehdi Tazi', 'avance', 'fr', 30, 250, 4.9, 190, 'publie', '2025-12-10', 6),
('Laravel', 'Créer des applications web avec le framework Laravel', 'Ahmed Benali', 'intermediaire', 'fr', 28, 220, 4.7, 145, 'publie', '2025-12-15', 1),
('Analyse de données avec Python', 'Analyser et visualiser des données avec Python', 'Sara Amrani', 'avance', 'ar', 32, 180, 4.6, 110, 'publie', '2026-01-10', 2);