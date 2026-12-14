use moodtape;

-- ajoute un morceau dans ma playlist

INSERT INTO morceaux (titre, artiste, genre, duree_en_secondes, annee, nombre_decoutes, date_dajout, playlist_id)
VALUES
('Pluie Casablanca', 'Nadia Alami', 'Lo-Fi', 185, 2024, 1420, '2026-01-12', 3);

-- quand j'écoute un morceau, ses écoutes augmentent de 1
UPDATE morceaux set nombre_decoutes =1 where id=1;

-- je retire un morceau de ma playlist (DELETE)

DELETE FROM morceaux where id=1;
