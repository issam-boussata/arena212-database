use arena212_db ;


--  ________________________niveaux 1  — Lire__________________
-- tous les joueurs
SELECT * FROM joueurs ;

-- -- Pseudo et Ville pour chaque joueur
SELECT Pseudo , Ville FROM joueurs ;

-- -- tous les ville san doublons
SELECT DISTINCT Ville FROM joueurs  ;


-- ___________________________Niveau 2 — Filtrer_____________

-- les tournois à venir.
SELECT * FROM tournois WHERE Statut = 'avenir' ;

-- -- les joueurs de Casablanca et de Rabat
SELECT * FROM joueurs WHERE Ville IN ('Rabat' , 'Casablanca') ;

-- -- les tournois dont le prize pool dépasse 5 000 DH.
SELECT * FROM tournois WHERE Prize_pool > 5000 ;

-- --  les tournois de décembre 2026
SELECT * FROM tournois WHERE Date_tournoi >= '2026-12-01' AND Date_tournoi < '2027-01-01' ; 

-- -- les joueurs dont le pseudo contient « king ».
SELECT * FROM joueurs WHERE Pseudo LIKE '%king%' ;


-- ______________Niveau 3 — Trier et limiter_____________

--  les tournois du plus récent au plus ancien.
SELECT * FROM tournois GROUP BY Date_tournoi DESC ;

-- le top 3 des plus gros prize pools.
SELECT *
FROM tournois
ORDER BY Prize_pool DESC
LIMIT 3 ;

-- les 5 derniers joueurs inscrits sur la plateforme.

SELECT * FROM joueurs 
ORDER BY Date_inscription 
LIMIT 5

-- _________________Niveau 4 — Calculer____________

-- le nombre total de joueurs.
SELECT COUNT(*) FROM joueurs    ; 

-- le prize pool total
SELECT COUNT(Prize_pool) FROM tournois ;

-- le prize pool moyenne
SELECT AVG(Prize_pool) FROM tournois ;

-- le prize pool minimum
SELECT MIN(Prize_pool) FROM tournois ;

-- le prize pool maximum
SELECT MAX(Prize_pool) FROM tournois ;

-- nombre de joueurs sont inscrits au tournoi n°1.
SELECT COUNT(DISTINCT(joueur_id))
FROM inscriptions 
WHERE Tournoi_id = (SELECT id FROM tournois ORDER BY Date_tournoi DESC LIMIT 1) ;

-- _________________Niveau 5 — Regrouper______________

-- le nombre de joueurs par ville.
SELECT Ville , COUNT(*) AS 'nombre joueur'
FROM joueurs 
GROUP BY Ville ;

-- le nombre de tournois par jeu.
SELECT jeux.id ,jeux.Titre , COUNT(*) AS 'nombre tournoi' 
FROM tournois
INNER JOIN jeux ON tournois.Jeu_id = jeux.id
GROUP BY jeux.id ;

-- les villes qui comptent au moins 3 joueurs.
SELECT Ville , COUNT(*) AS 'nombre_joueur'
FROM joueurs
GROUP BY Ville
HAVING COUNT(*) >= 3 ;

-- la liste des tournois avec le titre du jeu associé.
SELECT tournois.id , tournois.Nom , jeux.Titre
FROM tournois
LEFT JOIN jeux
ON jeux.id = tournois.Jeu_id 
GROUP BY tournois.id ;

--  les pseudos des joueurs inscrits à un tournoi donné.
SELECT joueurs.Pseudo , tournois.Nom AS 'tournoi'
FROM joueurs
INNER JOIN inscriptions 
ON inscriptions.joueur_id = joueurs.id
INNER JOIN tournois
ON tournois.id = inscriptions.Tournoi_id
WHERE tournois.Nom = 'Valorant Cup' ;

-- le pseudo de chaque joueur, le nom des tournois auxquels il participe et le titre des jeux associés.
SELECT j.Pseudo AS 'joueur' , t.Nom AS 'tournoi' , je.Titre AS 'jeu'
FROM joueurs j
INNER JOIN inscriptions
ON inscriptions.joueur_id = j.id
INNER JOIN tournois t 
ON t.id = inscriptions.Tournoi_id
INNER JOIN jeux je
ON je.id = t.Jeu_id ;

-- les joueurs inscrits aux tournois à venir, avec le nom et la date de chaque tournoi.
SELECT j.Pseudo AS 'joueur' , t.Nom AS 'tournoi' , t.Date_tournoi
FROM joueurs j
INNER JOIN inscriptions
ON inscriptions.joueur_id = j.id
INNER JOIN tournois t 
ON t.id = inscriptions.Tournoi_id 
-- WHERE t.Statut = 'avenir';

-- les gagnants des tournois terminés, avec leur pseudo, le nom du tournoi et les points remportés.
SELECT j.Pseudo AS 'joueur' , t.Nom AS 'tournoi' , i.Points_gagnes AS 'points'
FROM joueurs j
INNER JOIN inscriptions i
ON i.joueur_id = j.id
INNER JOIN tournois t 
ON t.id = i.Tournoi_id
WHERE t.Statut = 'termine' AND i.Points_gagnes > 0 ;



-- ____________________Niveau 7 — Analyser les performances______________

-- le nombre d'inscrits de chaque tournoi, y compris les tournois sans inscrit.
SELECT t.Nom AS 'tournoi' , COUNT(i.joueur_id) AS 'nombre_inscrit'
FROM tournois t 
LEFT JOIN inscriptions i 
ON t.id = i.Tournoi_id
GROUP BY t.id , t.Nom ;

-- le nombre de tournois organisés pour chaque jeu, y compris les jeux sans tournoi.
SELECT j.Titre AS 'jeu' , COUNT(t.Jeu_id) AS 'nombre_tournoi'
FROM jeux j
LEFT JOIN tournois t 
ON t.Jeu_id = j.id 
GROUP BY j.id , j.Titre ;

-- le nombre de participations de chaque joueur, y compris les joueurs n'ayant jamais participé.
SELECT j.Pseudo AS 'joueur' , COUNT(i.joueur_id) AS 'nombre_participation'
FROM joueurs j 
LEFT JOIN inscriptions i 
ON i.joueur_id = j.id
GROUP BY j.id , j.Pseudo ;

-- les joueurs ayant participé à au moins 3 tournois terminés.
SELECT j.id , j.Pseudo , COUNT(i.joueur_id) AS nombre_inscrit , t.Statut 
FROM joueurs j 
INNER JOIN inscriptions i 
ON i.joueur_id = j.id 
INNER JOIN tournois t 
ON t.id = i.Tournoi_id
WHERE t.Statut = 'termine'
GROUP BY j.Pseudo 
HAVING COUNT(i.joueur_id) >= 3 ;

-- le nombre total de points remportés par les joueurs de chaque ville.
SELECT j.Ville , SUM(i.Points_gagnes) 
FROM joueurs j 
LEFT JOIN inscriptions i 
ON i.joueur_id = j.id 
GROUP BY j.Ville ;

--  le prize pool total des tournois pour chaque jeu.
SELECT j.Titre , SUM(t.Prize_pool) AS 'total_prize_pool'
FROM jeux j 
LEFT JOIN tournois t
ON j.id = t.Jeu_id  
GROUP BY j.Titre ;