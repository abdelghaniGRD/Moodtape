-- As a user, I want to see the tracks with the name and mood of their playlist.

select morceaux.titre, playlists.mood 
from morceaux 
inner join playlists on playlists.id=morceaux.playlist_id;

-- As a user, I want to know the total duration of each playlist, along with its name.

select 
        coalesce( sum(morceaux.duree_en_secondes),0) as playlist_duration, 
        playlists.nom 
from playlists 
left join morceaux 
on playlists.id=morceaux.playlist_id
group by playlists.id;

-- As a member of the team, I want to see empty playlists.

select 
        sum(morceaux.duree_en_secondes) as playlist_duration,
        playlists.name 
from playlists
left join morceaux 
on playlists.id=morceaux.playlist_id
group by playlists.id 
having playlist_duration is null;

-- As a member of the team, I want to know the number of tracks per mood.

select 
        playlists.mood, 
        count(morceaux.id) as tracks_per_mood 

from playlists
right join morceaux
on playlists.id=morceaux.playlist_id
group by playlists.mood;

-- As a developer, I propose a second ERD where a track can be in multiple playlists, explained in the README.

