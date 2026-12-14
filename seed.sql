use moodtape;

insert into playlists(nom ,pseudo_du_createur,mood,is_public,date_creation) 
values ("playlist 1","hello world","study",false,CURRENT_DATE);

insert into playlists(nom ,pseudo_du_createur,mood,is_public,date_creation) 
values ("playlist 2","hello world","gym",true,CURRENT_DATE);

insert into playlists(nom ,pseudo_du_createur,mood,is_public,date_creation) 
values ("playlist 4","hello world","chill",true,CURRENT_DATE);


-- insert into playlists(nom ,pseudo_du_createur,mood,is_public,date_creation) 
-- values ("","","",false,CURRENT_DATE);


INSERT INTO morceaux (titre, artiste, genre, duree_en_secondes, annee, nombre_decoutes, date_dajout, playlist_id)
VALUES
('Pluie d''Été sur Casablanca', 'Nadia Alami', 'Lo-Fi', 185, 2024, 1420, '2026-01-12', 1),
('Minuit à l''Atelier', 'Nadia Alami', 'Lo-Fi', 210, 2024, 980, '2026-01-18', 1),
('Horizon Synthétique', 'Kaelen Vance', 'Synthwave', 245, 2023, 3210, '2026-02-03', 2),
('Néon et Bitume', 'Kaelen Vance', 'Synthwave', 198, 2025, 2150, '2026-02-14', 2),
('Vitesse Lumière', 'Kaelen Vance', 'Synthwave', 230, 2025, 1890, '2026-03-01', 2),
('Café Sans Sucre', 'Les Ombres du Port', 'Jazz', 312, 2021, 740, '2026-03-19', 1),
('Ruelle des Souvenirs', 'Les Ombres du Port', 'Jazz', 284, 2022, 620, '2026-04-05', 3),
('Écho des Dunes', 'Sami Bennis & Le Collectif', 'Electro', 260, 2025, 4500, '2026-04-22', 2),
('Mirage Urbain', 'Sami Bennis & Le Collectif', 'Electro', 225, 2026, 3100, '2026-05-10', 4),
('Cendres et Verre', 'Orion Velours', 'Indie Rock', 215, 2023, 1560, '2026-05-28', 3),
('Dernier Train pour le Nord', 'Orion Velours', 'Indie Rock', 240, 2024, 2030, '2026-06-11', 3),
('Faux Départ', 'Orion Velours', 'Indie Rock', 192, 2024, 890, '2026-06-30', 3),
('Aube Boréale', 'Mila Solis', 'Ambient', 340, 2022, 1120, '2026-07-15', 1),
('Silence d''Argent', 'Mila Solis', 'Ambient', 295, 2025, 540, '2026-08-02', 5),
('Code Source', 'Zayd K', 'Hip-Hop', 176, 2025, 5200, '2026-08-19', 4),
('Boucle Infinie', 'Zayd K', 'Hip-Hop', 189, 2026, 4890, '2026-09-04', 4),
('Poussière d''Étoiles', 'Zayd K', 'Hip-Hop', 204, 2026, 3750, '2026-09-25', 4),
('Sérénade Mécanique', 'Clara Vane', 'Classique', 365, 2020, 410, '2026-10-08', 5),
('Nocturne en Sol Mineur', 'Clara Vane', 'Classique', 310, 2023, 670, '2026-10-29', 5),
('Marée Haute', 'Tarik Mansouri', 'Pop', 195, 2025, 6100, '2026-11-12', 4),
('Cartes Postales', 'Tarik Mansouri', 'Pop', 208, 2026, 2940, '2026-11-27', 3),
('Feux d''Artifice', 'Lina & Les Éclairs', 'Pop', 182, 2026, 1250, '2026-12-09', 2);

