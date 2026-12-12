

-- requête 1
SELECT * FROM employe
JOIN service ON employe.service_id=service.id
ORDER BY service;



-- requête 2
SELECT * FROM employe
JOIN service ON employe.service_id=service.id
ORDER BY employe.nom;


-- 2. Le nombre d'employé·e·s par service.
-- requête 3
SELECT s.nom AS service, COUNT(e.id) AS nb_employes
FROM service s
JOIN employe e ON e.service_id = s.id
GROUP BY s.id, s.nom;


--- 3. Le chiffre d'affaires total de la machine à café sur la période, en euros.
-- requête 4
SELECT  ROUND(SUM(prix_centimes)/100.0 , 2) AS "Total en Euros"  
FROM transaction_cafe;

-- 4. Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?
-- requête 5

SELECT boisson, COUNT(boisson) 
FROM transaction_cafe 
GROUP by boisson 
ORDER BY count DESC;



-- 5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.
-- requête 6

SELECT e.nom, e.prenom, ROUND((SUM(prix_centimes) /100),2) AS "Total en Euros"
FROM employe e
JOIN transaction_cafe t ON e.id = t.employe_id
GROUP BY e.nom, e.prenom
ORDER BY "Total en Euros" DESC;

-- 6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. 
-- Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.
-- requête 7

SELECT e.nom, e.prenom, employe_id,
    COUNT(t.id) AS nombre_cafés,
    COUNT(DISTINCT horodatage::date) AS nombre_jours,
    ROUND(COUNT(*)::numeric / COUNT(DISTINCT t.horodatage::date), 2) AS moyenne_par_jour
FROM transaction_cafe t
JOIN employe e ON e.id = t.employe_id
GROUP BY e.nom, e.prenom, employe_id
HAVING COUNT(t.id)::numeric / COUNT(DISTINCT t.horodatage::date) >= 4
ORDER BY moyenne_par_jour;

--7. Pour la personne repérée en 6 : à quelles heures tire-t-elle ses cafés ?
-- requête 8

SELECT e.nom, e.prenom, employe_id, boisson, horodatage
FROM transaction_cafe t
JOIN employe e ON e.id = t.employe_id
WHERE t.employe_id =3
AND e.nom ='Petit'
AND e.prenom='Marc';


-- 8. Tous les badgeages effectués après 21h, triés par date. 
-- Observe les sens : des sorties tardives, c'est normal. Et le reste ?
-- requête 9

SELECT *
FROM badgeage
WHERE horodatage::time > '21:00'
ORDER BY horodatage;




--9. Isole les entrées après 21h. Qui ? Quelle porte ? Quelles dates ?
-- Par l'entrée arriere, le 16,17, et 18 juin 2026.
-- requête 10


SELECT e.id, nom, prenom, porte, sens, horodatage::date
FROM badgeage b
JOIN employe e ON b.employe_id = e.id
WHERE horodatage::time > '21:00'
AND sens = 'entree'
ORDER BY horodatage::date;


-- 10. Cette personne était-elle censée être là ? 
-- Croise avec la table conge : liste les badgeages effectués par un·e employé·e pendant l'un de ses congés.
-- requête 11
SELECT *
FROM badgeage b
JOIN conge c ON c.employe_id = b.employe_id
WHERE b.employe_id = 15
AND b.horodatage::date BETWEEN c.date_debut AND c.date_fin
ORDER BY horodatage::date;

-- 11. Le badge a aussi servi à la machine à café ces soirs-là. Prouve-le.
-- requête 12

SELECT *
FROM conge c
JOIN transaction_cafe t ON t.employe_id = c.employe_id 
WHERE t.employe_id = 15
AND t.horodatage::date BETWEEN c.date_debut AND c.date_fin
ORDER BY t.horodatage::date;

-- 12. La question à 1 million : qui était physiquement présent·e ces soirs-là ? 
-- Le badge de la porte peut s'emprunter…
-- mais on vient en voiture avec son propre badge de parking. 
-- Croise les accès parking avec les horaires des badgeages suspects.
-- requête 13

SELECT employe_id, horodatage, sens, e.nom, e.prenom
FROM acces_parking a
JOIN employe e ON a.employe_id = e.id
WHERE horodatage::date BETWEEN '2026-06-16' AND '2026-06-18'
AND horodatage::time > '21:00'
ORDER BY horodatage ASC;

-- 13. Vérifie ton hypothèse : la personne suspectée a-t-elle badgé à une porte avec son propre badge ces soirs-là ? 
-- requête 14


SELECT employe_id, horodatage, sens, porte,  e.nom, e.prenom
FROM badgeage b
JOIN employe e ON b.employe_id = e.id
WHERE horodatage::date BETWEEN '2026-06-16' AND '2026-06-18'
AND horodatage::time > '21:00'
ORDER BY horodatage ASC;

-- Que faisait-elle les jours en question (ses badgeages en journée) ?
-- requête 15

SELECT b.employe_id, b.horodatage, sens, porte,  e.nom, e.prenom
FROM badgeage b
JOIN employe e ON b.employe_id = e.id
WHERE b.horodatage::date BETWEEN '2026-06-16' AND '2026-06-18'
AND e.id= 16
ORDER BY b.horodatage ASC;

-- requête 16

SELECT t.employe_id, t.horodatage, boisson, e.nom, e.prenom
FROM transaction_cafe t
JOIN employe e ON t.employe_id = e.id
WHERE t.horodatage::date BETWEEN '2026-06-16' AND '2026-06-18'
AND e.id= 16
ORDER BY t.horodatage ASC;


-- requête 17

SELECT prenom_visiteur, nom_visiteur, v.employe_id AS "Employé visité"
FROM visiteur
JOIN visite v ON v.visiteur_id = visiteur.id;



-- requête 18
SELECT COUNT(employe_id), employe_id 
FROM visite
GROUP BY employe_id;