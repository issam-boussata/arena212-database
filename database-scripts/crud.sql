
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

