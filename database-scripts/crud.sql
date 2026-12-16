
--  ajouter 
-- un jeu 
INSERT INTO jeux (id ,Titre , Genre , Plateforme ) VALUES (7, 'Valorant', 'FPS', 'PC') ;
-- un joueur
INSERT INTO joueurs (id , Pseudo , Nom_complet , Email , Ville , Date_naissance , Date_inscription) values (21, 'Piixel', 'saaid Saad', 'saad@gmail.com', 'Tanger', '2001-08-26' , DEFAULT);
-- un tournoi
INSERT INTO tournois (id , Nom , Jeu_id , Ville , Date_tournoi , Prize_pool , Statut) VALUES (9, 'FIFA Open', 7, 'Tanger', '2027-01-20', 7000, 'avenir'); 
-- un inscription
INSERT INTO inscriptions (joueur_id , Tournoi_id , Date_inscription , Classement_final , Points_gagnes) VALUES (21, 9, '2026-12-12 10:30:00', NULL, 0);



-- modifier 
UPDATE jeux SET Titre = 'Rocket League' , Genre = 'sport' WHERE id = 7 ;

UPDATE joueurs SET Ville = 'Rabat' WHERE Nom_complet = 'Zakaria Lahlou' ;


-- Supprimer 

DELETE FROM joueurs WHERE Ville = 'Tanger' ;

-- supprimer tous les jeux
DELETE FROM jeux  ;


--  Afficher 

SELECT * FROM tournois ;
SELECT Titre FROM jeux ;


--  et requêtes des niveaux 1 et 2.

--  niveaux 1
-- tous les joueurs
SELECT * FROM joueurs ;

-- Pseudo et Ville pour chaque joueur
SELECT Pseudo , Ville FROM joueurs ;

-- tous les ville san doublons
SELECT DISTINCT Ville FROM joueurs  ;


-- Niveau 2 — Filtrer

-- les tournois à venir.
SELECT * FROM tournois WHERE Statut = 'avenir' ;

-- les joueurs de Casablanca et de Rabat
SELECT * FROM joueurs WHERE Ville IN ('Rabat' , 'Casablanca') ;

-- les tournois dont le prize pool dépasse 5 000 DH.
SELECT * FROM tournois WHERE Prize_pool > 5000 ;

--  les tournois de décembre 2026
SELECT * FROM tournois WHERE Date_tournoi >= '2026-12-01' AND Date_tournoi < '2027-01-01' ; 

-- les joueurs dont le pseudo contient « king ».
SELECT * FROM joueurs WHERE Pseudo LIKE '%king%' ;