use arena212_db ;


-- le pseudo de chaque joueur ayant remporté au moins un tournoi terminé, sa ville et son nombre de  victoires. Trier du plus grand au plus petit nombre de victoires.
SELECT j.Pseudo , j.Ville , COUNT(i.joueur_id) AS 'nombre_victoires' 
FROM joueurs j 
INNER JOIN inscriptions i 
ON j.id = i.joueur_id 
INNER JOIN tournois t 
ON t.id = i.Tournoi_id 
WHERE t.Statut = 'termine' AND i.Points_gagnes > 0 
GROUP BY j.id j.Pseudo j.Ville
ORDER BY COUNT(i.joueur_id) DESC ; 

-- Afficher les joueurs ayant participé à au moins deux tournois terminés, avec leur pseudo et leur moyenne de points par tournoi terminé. Trier par moyenne décroissante.
SELECT j.Pseudo , AVG(i.Points_gagnes) AS 'moyenne_points' 
FROM joueurs j 
INNER JOIN inscriptions i 
ON i.joueur_id = j.id 
INNER JOIN tournois t 
ON t.id = i.Tournoi_id 
GROUP BY j.id j.Pseudo
HAVING COUNT(i.joueur_id) > 2 AND t.Statut = 'termine' 
ORDER BY AVG(i.Points_gagnes) ;

-- Afficher chaque ville représentée par les joueurs, son nombre de joueurs distincts et le total des points gagnés dans les tournois terminés. Inclure les villes sans point gagné et trier par total décroissant.
SELECT j.Ville , COUNT( DISTINCT j.id) AS 'nombre_joueur' , COALESCE( SUM(i.Points_gagnes),0) AS 'total_points'
FROM joueurs j 
LEFT JOIN inscriptions i 
ON i.joueur_id = j.id 
LEFT JOIN tournois t 
ON t.id = i.Tournoi_id
AND t.Statut = 'termine' 
GROUP BY j.Ville 
ORDER BY SUM(i.Points_gagnes) DESC ;

-- Afficher le titre de chaque jeu et le nombre de joueurs distincts inscrits à ses tournois. Inclure les jeux sans inscription et trier par nombre de joueurs décroissant.
SELECT je.Titre , COUNT(DISTINCT jo.id) AS 'nombre_joueur' 
FROM jeux je
LEFT JOIN tournois t 
ON t.Jeu_id = je.id
LEFT JOIN inscriptions i 
ON i.Tournoi_id = t.id 
LEFT JOIN joueurs jo 
ON jo.id = i.joueur_id
GROUP BY je.id , je.Titre 
ORDER BY  COUNT(DISTINCT jo.id)  DESC ;