
USE arena212_db ;

-- - remplir table jeux -------------------
INSERT INTO jeux (id ,Titre , Genre , Plateforme ) values 
(1, 'Valorant', 'FPS', 'PC'),
(2, 'Counter Strike 2', 'FPS', 'PC'),
(3, 'FIFA 25', 'Sport', 'Console'),
(4, 'Rocket League', 'Sport', 'PC'),
(5, 'Tekken 8', 'Combat', 'Console'),
(6, 'Fortnite', 'Battle Royale', 'PC');



-- remplir table joueurs --------------------
INSERT INTO joueurs (id , Pseudo , Nom_complet , Email , Ville , Date_naissance , Date_inscription) values 
(1, 'Shadow', 'Ahmed Alaoui', 'ahmed@gmail.com', 'Casablanca', '2002-04-12' , DEFAULT),
(2, 'Ghost', 'Yassine Karim', 'yassine@gmail.com', 'Rabat', '2001-07-20' , DEFAULT),
(3, 'Sniper', 'Omar Idrissi', 'omar@gmail.com', 'Tanger', '2003-02-15' , DEFAULT),
(4, 'Dragon', 'Hamza Amrani', 'hamza@gmail.com', 'Marrakech', '2000-11-08' , DEFAULT),
(5, 'Ninja', 'Mehdi Bennis', 'mehdi@gmail.com', 'Agadir', '2002-09-17' , DEFAULT),
(6, 'Phoenix', 'Anas Fassi', 'anas@gmail.com', 'Casablanca', '2001-03-25' , DEFAULT),
(7, 'Wolf', 'Bilal Mansouri', 'bilal@gmail.com', 'Rabat', '2003-06-10' , DEFAULT),
(8, 'Hunter', 'Ayoub Tazi', 'ayoub@gmail.com', 'Tanger', '2002-12-05' , DEFAULT),
(9, 'Storm', 'Reda Naciri', 'reda@gmail.com', 'Fes', '2001-01-30' , DEFAULT),
(10, 'Blade', 'Soufiane Haddad', 'soufiane@gmail.com', 'Agadir', '2000-08-14' , DEFAULT),
(11, 'Cobra', 'Zakaria Lahlou', 'zakaria@gmail.com', 'Casablanca', '2002-05-22' , DEFAULT),
(12, 'Titan', 'Karim Saidi', 'karim@gmail.com', 'Marrakech', '2003-10-11' , DEFAULT),
(13, 'Raven', 'Imad Chraibi', 'imad@gmail.com', 'Rabat', '2001-04-19' , DEFAULT),
(14, 'Frost', 'Sami El Fadili', 'sami@gmail.com', 'Tanger', '2002-07-07' , DEFAULT),
(15, 'Viper', 'Nabil Ait Ali', 'nabil@gmail.com', 'Fes', '2000-02-28' , DEFAULT),
(16, 'Ace', 'Rayan Berrada', 'rayan@gmail.com', 'Agadir', '2003-09-03' , DEFAULT),
(17, 'King', 'Ilyas Bennani', 'ilyas@gmail.com', 'Casablanca', '2001-12-16' , DEFAULT),
(18, 'Zero', 'Amine Tahiri', 'amine@gmail.com', 'Rabat', '2002-06-21' , DEFAULT),
(19, 'Flash', 'Ismail Rami', 'ismail@gmail.com', 'Marrakech', '2003-01-09' , DEFAULT),
(20, 'Pixel', 'Walid Saad', 'walid@gmail.com', 'Tanger', '2001-08-26' , DEFAULT);


-- - remplir table tournois ---------------
INSERT INTO tournois (id , Nom , Jeu_id , Ville , Date_tournoi , Prize_pool , Statut) VALUES 
(1, 'Valorant Cup', 1, 'Casablanca', '2026-10-10', 10000, 'termine'),
(2, 'FIFA Championship', 3, 'Rabat', '2026-10-20', 8000, 'termine'),
(3, 'Rocket League Masters', 4, 'Tanger', '2026-11-05', 6000, 'termine'),
(4, 'Tekken Battle', 5, 'Marrakech', '2026-11-15', 5000, 'termine'),
(5, 'CS2 Pro League', 2, 'Agadir', '2026-12-05', 12000, 'encours'),
(6, 'Fortnite Arena', 6, 'Casablanca', '2026-12-20', 9000, 'avenir'),
(7, 'Valorant Winter Cup', 1, 'Rabat', '2027-01-10', 15000, 'avenir'),
(8, 'FIFA Open', 3, 'Tanger', '2027-01-20', 7000, 'avenir');


-- - remplir table inscriptions ----------------
INSERT INTO inscriptions (joueur_id , Tournoi_id , Date_inscription , Classement_final , Points_gagnes) VALUES 
(1, 1, '2026-10-01 10:00:00', 1, 100),
(2, 1, '2026-10-01 10:10:00', 2, 80),
(3, 1, '2026-10-01 10:20:00', 3, 60),
(4, 1, '2026-10-01 10:30:00', 4, 40),
(5, 1, '2026-10-01 10:40:00', 5, 20),
(6, 1, '2026-10-01 10:50:00', NULL, 0),
(1, 2, '2026-10-10 10:00:00', 1, 100),
(3, 2, '2026-10-10 10:10:00', 2, 80),
(5, 2, '2026-10-10 10:20:00', 3, 60),
(7, 2, '2026-10-10 10:30:00', 4, 40),
(9, 2, '2026-10-10 10:40:00', 5, 20),
(10, 2, '2026-10-10 10:50:00', NULL, 0),
(2, 3, '2026-10-25 10:00:00', 1, 100),
(4, 3, '2026-10-25 10:10:00', 2, 80),
(6, 3, '2026-10-25 10:20:00', 3, 60),
(8, 3, '2026-10-25 10:30:00', 4, 40),
(12, 3, '2026-10-25 10:40:00', 5, 20),
(13, 3, '2026-10-25 10:50:00', NULL, 0),
(1, 4, '2026-11-05 10:00:00', 1, 100),
(5, 4, '2026-11-05 10:10:00', 2, 80),
(9, 4, '2026-11-05 10:20:00', 3, 60),
(12, 4, '2026-11-05 10:30:00', 4, 40),
(15, 4, '2026-11-05 10:40:00', 5, 20),
(16, 4, '2026-11-05 10:50:00', NULL, 0),
(2, 5, '2026-12-01 10:00:00', NULL, 0),
(3, 5, '2026-12-01 10:10:00', NULL, 0),
(4, 5, '2026-12-01 10:20:00', NULL, 0),
(6, 5, '2026-12-01 10:30:00', NULL, 0),
(8, 5, '2026-12-01 10:40:00', NULL, 0),
(10, 5, '2026-12-01 10:50:00', NULL, 0),
(14, 6, '2026-12-10 10:00:00', NULL, 0),
(15, 6, '2026-12-10 10:10:00', NULL, 0),
(17, 6, '2026-12-10 10:20:00', NULL, 0),
(18, 6, '2026-12-10 10:30:00', NULL, 0),
(1, 7, '2026-12-12 10:00:00', NULL, 0),
(3, 7, '2026-12-12 10:10:00', NULL, 0),
(5, 7, '2026-12-12 10:20:00', NULL, 0),
(7, 7, '2026-12-12 10:30:00', NULL, 0);