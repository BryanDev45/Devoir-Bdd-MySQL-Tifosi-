-- 1 Afficher la liste des noms des focaccias par ordre alphabétique croissant
SELECT nom
FROM focaccia
ORDER BY nom;
-- Résultats attendus : affichage des noms par ordre alphabétique
-- Résulttats obtenus : Américaine
--  Emmentalaccia
--  Gorgonzollaccia
--  Hawaienne
--  Mozaccia
--  Paysanne
--  Raclaccia
--  Tradizione

-- 2 Afficher le nombre total d'ingrédients
SELECT COUNT(*)
FROM ingredient;
-- Résultats attendus : Affichage de la quantité totale d'ingrédients
-- Résulttats obtenus : 25

-- 3 Afficher le prix moyen des focaccias
SELECT AVG(prix)
FROM focaccia;
-- Résultats attendus : Affichage du prix moyen des focaccias
-- Résulttats obtenus : 10.375000

-- 4 Afficher la liste des boissons avec leur marque, triée par nom de boisson
SELECT boisson.nom AS nom_boisson, marque.nom AS nom_marque
FROM boisson
JOIN marque ON boisson.id_marque = marque.id_marque
ORDER BY boisson.nom;
-- Résultats attendus : Affichage de la liste de l'ensemble des boissons avec leur marque, triée par nom de boisson
-- Résulttats obtenus : 
--  Capri-sun | Coca-cola
--  Coca-cola original | Coca-cola
--  Coca-cola zéro | Coca-cola
--  Eau de source | Cristalline
--  Fanta citron | Coca-cola
--  Fanta orange | Coca-cola
--  Lipton Peach | Pepsico
--  Lipton zéro citron | Pepsico
--  Monster energy ultra blue | Monster
--  Monster energy ultra gold | Monster
--  Pepsi | Pepsico
--  Pepsi Max Zéro | Pepsico

-- 5 Afficher la liste des ingrédients pour une Raclaccia
SELECT ingredient.nom
FROM ingredient
WHERE ingredient.id_ingredient IN (
    SELECT id_ingredient
    FROM comprend
    WHERE id_focaccia = (SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia')
);
-- Résultats attendus : Affichage unique de la liste des ingrédients pour une Raclaccia
-- Résulttats obtenus : 
--  Ail
--  Base Tomate
--  Champignon
--  Cresson
--  Parmesan
--  Poivre
--  Raclette

-- 6 Afficher le nom et le nombre d'ingrédients pour chaque foccacia
SELECT focaccia.nom, COUNT(comprend.id_ingredient) AS NB_ingredient
FROM focaccia
JOIN comprend ON focaccia.id_focaccia = comprend.id_focaccia
GROUP BY focaccia.nom;
-- Résultats attendus : une liste de chaque focaccia avec son nombre d'ingrédients
-- Résulttats obtenus : 
--  Américaine | 8
--  Emmentalaccia | 7
--  Gorgonzollaccia | 8
--  Hawaienne | 9
--  Mozaccia | 10
--  Paysanne | 12
--  Raclaccia | 7
--  Tradizione | 9

-- 7 Afficher le nom de la focaccia qui a le plus d'ingrédients
SELECT focaccia.nom
FROM focaccia
JOIN comprend ON focaccia.id_focaccia = comprend.id_focaccia
GROUP BY focaccia.nom
ORDER BY COUNT(comprend.id_ingredient) DESC LIMIT 1;
-- Résultats attendus : une ligne avec le nom de la focaccia ayant le plus d'ingrédient
-- Résulttats obtenus : Paysanne

-- 8 Afficher la liste des focaccia qui contiennent de l'ail
SELECT focaccia.nom
FROM focaccia
JOIN comprend ON focaccia.id_focaccia = comprend.id_focaccia
WHERE comprend.id_ingredient = (SELECT id_ingredient FROM ingredient WHERE nom = "ail");
-- Résultats attendus : La liste des noms de focaccia contenant de l'ail
-- Résulttats obtenus : 
--  Mozaccia
--  Gorgonzollaccia
--  Raclaccia
--  Paysanne

-- 9 Afficher la liste des ingrédients inutilisés
SELECT ingredient.nom
FROM ingredient
LEFT JOIN comprend ON ingredient.id_ingredient = comprend.id_ingredient
WHERE comprend.id_ingredient IS NULL;
-- Résultats attendus : Affichage de la liste des noms d'ingrédients inutilisés
-- Résulttats obtenus : 
--  Salami
--  Tomate cerise

-- 10 Afficher la liste des focaccia qui n'ont pas de champignons
SELECT focaccia.nom
FROM focaccia
WHERE focaccia.id_focaccia NOT IN (SELECT comprend.id_focaccia FROM comprend LEFT JOIN ingredient ON comprend.id_ingredient = ingredient.id_ingredient WHERE ingredient.nom = 'champignon' GROUP BY comprend.id_focaccia);
-- Résultats attendus : Affichage de la liste des noms de focaccia qui n'ont pas de champignons
-- Résulttats obtenus : 
--  Américaine
--  Hawaienne
