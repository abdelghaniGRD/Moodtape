-- **Niveau 1 — Lire**

-- En tant qu'utilisateur·rice, je veux voir tout le catalogue.

select * from playlists;

--  je veux voir le titre et l'artiste de chaque morceau

select titre, artiste from morceaux;

--  je veux voir les playlists avec leur mood.

select nom, mood from playlists;

-- je veux voir les genres, sans doublon.
select DISTINCT genre from morceaux;

-- **Niveau 2 — Filtrer**

-- je veux voir les morceaux de Rap.

select * from morceaux where genre='Rap'

-- je veux voir les morceaux d'un artiste précis.

select * from morceaux where artiste='Nadia Alami'

-- je veux voir les morceaux de plus de 4 minutes.

select * from morceaux where duree_en_secondes>240

--  je veux voir les morceaux sortis entre 2020 et 2024.

select * from morceaux where annee between 2020 and 2024

-- je cherche les titres qui contiennent « nuit ».

select * from morceaux where titre like "%nuit%"

--  je veux voir le Raï, le Gnaoua et le Chaâbi en une seule requête.

select * from morceaux where genre in('Raï' ,'Gnaoua' ,'Chaâbi')

--  je veux voir les playlists privées au mood study.

select * from playlists where is_public=false and mood="study"

-- **Niveau 3 — Trier et limiter**

-- je veux voir les morceaux du plus récent au plus ancien.

select * from morceaux order by annee desc;

--  je veux voir le Top 5 des morceaux les plus écoutés.

select * from morceaux order by nombre_decoutes desc limit 5;

-- je veux voir les 3 morceaux les plus courts.

select * from morceaux order by duree_en_secondes asc limit 3;

-- je veux voir les morceaux triés par genre, puis par titre.

select id,titre,artiste,genre from morceaux order by genre asc,titre asc;

--  je veux voir les 10 derniers morceaux ajoutés

select * from morceaux order by date_dajout desc;

-- **Niveau 4 — Calculer**

-- En tant que membre de l'équipe, je veux connaître le nombre total de morceaux.

select count(*) from morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée moyenne, en secondes puis en minutes arrondies.

 select avg(duree_en_secondes) as duree_my_inseconds,
        avg(duree_en_secondes) / 60 as duree_en_minutes from morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée du morceau le plus long et du plus court.

 select max(duree_en_secondes) as plus_long,
         min(duree_en_secondes) as plus_court
                
                 from morceaux ;

-- En tant que membre de l'équipe, je veux connaître le total des écoutes de la plateforme.

select sum(nombre_decoutes) from morceaux;

-- En tant que membre de l'équipe, je veux connaître la durée totale du catalogue en minutes.

SELECT SUM(duree_en_secondes) / 60 AS duree_totale_minutes
FROM morceaux;

-- En tant que créateur·rice, je veux savoir combien de morceaux contient la playlist n°1.

select * from morceaux where playlist_id=1


-- **Niveau 5 — Regrouper :**

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par genre.

select genre,count(*) from morceaux group by genre;

-- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.

select artiste, sum(nombre_decoutes) as écoutes_par_artiste 
from morceaux 
group by artiste 
order by écoutes_par_artiste desc;

-- En tant que membre de l'équipe, je veux voir les genres qui ont au moins 3 morceaux.

select genre, count(*) as nombre_morceaux  
from morceaux  
group by genre 
having nombre_morceaux >= 3;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux de chaque playlist.

select playlists.nom, count(morceaux.id) from playlists 
left join morceaux on playlists.id=morceaux.playlist_id 
group by playlists.id;

-- En tant que membre de l'équipe, je veux voir les playlists d'au moins 5 morceaux.

select playlists.nom,count(morceaux.id) as music_count 
from playlists 
left join morceaux on playlists.id=morceaux.playlist_id 
group by playlists.id 
having music_count>=5;