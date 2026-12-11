


CREATE TYPE motif_visite AS ENUM ('reunion', 'entretien', 'livraison', 'autre');


CREATE TABLE visiteur (
    id  INTEGER PRIMARY KEY ,
    nom_visiteur VARCHAR(50) NOT NULL,
    prenom_visiteur VARCHAR(50) NOT NULL,
    societe_visiteur VARCHAR(50) NOT NULL
 
);

CREATE TABLE visite (
    visiteur_id INTEGER PRIMARY KEY ,
    employe_id INTEGER NOT NULL REFERENCES employe(id),
    date_visite  DATE NOT NULL,
    motif motif_visite NOT NULL
    
);