TRUNCATE visite, visiteur;

INSERT INTO visiteur (id, nom_visiteur, prenom_visiteur, societe_visiteur) VALUES
  (1, 'Brochier', 'Richard', 'Ada'),
  (2, 'Martin', 'Léa', 'Ada'),
  (3, 'Petit', 'Robert', 'Cinéma Le Régal'),
  (4, 'Nguyen', 'Linh', 'Studio Lumen'),
  (5, 'Garnier', 'Laurent', 'Ada');

INSERT INTO visite (visiteur_id, employe_id, date_visite, motif) VALUES
  (1,  15, '2026-05-06', 'reunion'),
  (2,  16, '2026-05-06', 'entretien'),
  (3,  15, '2026-05-06', 'reunion'),
  (4,  18, '2026-05-07', 'livraison'),
  (5,  25, '2026-05-08', 'reunion'),
  (6,  3,  '2026-05-07', 'entretien'),
  (7,  15, '2026-05-08', 'autre'),
  (8,  34, '2026-05-11', 'livraison'),
  (9,  18, '2026-05-11', 'entretien'),
  (10, 16, '2026-05-12', 'reunion');