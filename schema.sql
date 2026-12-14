DROP DATABASE IF EXISTS moodtape;

create database moodtape;

use moodtape;

CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom varchar(255) not null,
    pseudo_du_createur varchar(255) not null,
    mood enum('study','gym','chill','road_trip','party') not null,
    is_public tinyint DEFAULT 1,
    date_creation year DEFAULT(CURRENT_DATE)
);

CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre varchar(255) not null,
    artiste varchar(255) not null,
    genre varchar(255) not null,
    duree_en_secondes int not null check(duree_en_secondes>0),
    annee year,
    nombre_decoutes int default 0 check(nombre_decoutes>=0),
    date_dajout date default (CURRENT_DATE),
    playlist_id int not null,
     constraint fk_list 
     foreign key (playlist_id) 
     references playlists(id) 
     on delete cascade
);