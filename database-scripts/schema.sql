
CREATE DATABASE IF NOT EXISTS  arena212_db ;

USE arena212_db ;

-- Table `jeux`
CREATE TABLE IF NOT EXISTS jeux (
    id INT AUTO_INCREMENT  PRIMARY KEY  ,
    Titre VARCHAR(50) NOT NULL UNIQUE  , 
    Genre ENUM("FPS", "Sport", "Combat", "Battle Royale", "Course", "MOBA") NOT NULL ,
    Plateforme ENUM("PC" , "Console" , "Mobile") 
);

-- Table `joueurs`
CREATE TABLE IF NOT EXISTS joueurs (
    id INT PRIMARY KEY AUTO_INCREMENT ,
    Pseudo VARCHAR(50) NOT NULL UNIQUE ,
    Nom_complet VARCHAR(50) NOT NULL ,
    Email VARCHAR(50) NOT NULL UNIQUE ,
    Ville VARCHAR(50) NOT NULL ,
    Date_naissance DATE ,
    Date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP 
);

-- Table `tournois`
CREATE TABLE IF NOT EXISTS tournois (
    id INT PRIMARY KEY AUTO_INCREMENT ,
    Nom VARCHAR(50) NOT NULL ,
    Jeu_id INT NOT NULL  ,
    Ville VARCHAR(50) NOT NULL ,
    Date_tournoi DATE NOT NULL ,
    Prize_pool DECIMAL(10,2) DEFAULT 0 CHECK (Prize_pool >= 0) ,
    Statut ENUM('avenir', 'encours' , 'termine') DEFAULT 'avenir' ,
    FOREIGN KEY (Jeu_id) REFERENCES jeux(id) ON DELETE RESTRICT 
);

-- Table `inscriptions`
CREATE TABLE IF NOT EXISTS inscriptions (
    joueur_id INT NOT NULL ,
    Tournoi_id INT NOT NULL ,
    Date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP ,
    Classement_final INT CHECK(Classement_final > 0) ,
    Points_gagnes INT DEFAULT 0 CHECK(Points_gagnes >= 0)  ,
    PRIMARY KEY (joueur_id , Tournoi_id) ,
    FOREIGN KEY (Tournoi_id) REFERENCES tournois(id) ON DELETE CASCADE ,
    FOREIGN KEY (joueur_id) REFERENCES joueurs(id) ON DELETE CASCADE 
);