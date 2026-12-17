USE skillnest;

-- US 2 : Ajouter un nv cours dans une catégorie existante

-- Vérifier l'identifiant de la catégorie
SELECT id
FROM categories
WHERE nom = 'Développement Web';

-- Ajouter un nouveau cours
INSERT INTO courses (
    titre,
    description,
    formateur,
    niveau,
    langue,
    duree,
    prix,
    rating,
    enrolled,
    status,
    publication_date,
    category_id
)
VALUES (
    'Java avancé',
    'Apprendre la programmation avancée avec Java',
    'Bouchra Eddif',
    'avance',
    'fr',
    30,
    200,
    4.5,
    0,
    'brouillon',
    NULL,
    1
);