--- L'audit demandé par la direction
--- Requêtes obligatoires

--- 1. La liste des employé·e·s avec le nom de leur service, triée par service puis par nom.

SELECT * FROM employe
JOIN service ON employe.service_id=service.id
ORDER BY service;

--- id |    nom    |  prenom  | service_id | date_embauche | id |         nom         | etage 
--- ----+-----------+----------+------------+---------------+----+---------------------+-------
---   2 | Mansouri  | Karim    |          1 | 2017-09-04    |  1 | Direction           |     3
---   1 | Delcourt  | Anne     |          1 | 2015-03-09    |  1 | Direction           |     3
---   3 | Petit     | Marc     |          2 | 2019-01-14    |  2 | Conseil             |     2
---   4 | Nguyen    | Linh     |          2 | 2020-06-01    |  2 | Conseil             |     2
---   5 | Rousseau  | Camille  |          2 | 2018-11-05    |  2 | Conseil             |     2
---   6 | Diallo    | Aïssatou |          2 | 2021-02-15    |  2 | Conseil             |     2
---   7 | Marchetti | Paolo    |          2 | 2016-05-23    |  2 | Conseil             |     2
---   8 | Lefevre   | Julie    |          2 | 2022-09-12    |  2 | Conseil             |     2
---   9 | Ben Salem | Mehdi    |          2 | 2019-04-08    |  2 | Conseil             |     2
---  10 | Kowalski  | Eva      |          2 | 2023-01-09    |  2 | Conseil             |     2
---  11 | Garnier   | Thomas   |          2 | 2020-10-19    |  2 | Conseil             |     2
---  12 | Traoré    | Fatou    |          2 | 2021-06-07    |  2 | Conseil             |     2
---  13 | Morel     | Lucas    |          2 | 2022-03-14    |  2 | Conseil             |     2
---  14 | Haddad    | Sarah    |          2 | 2024-02-05    |  2 | Conseil             |     2
---  18 | Okonkwo   | David    |          3 | 2021-11-08    |  3 | Data                |     1
---  15 | Benali    | Nadia    |          3 | 2018-09-03    |  3 | Data                |     1
---  17 | Fontaine  | Chloé    |          3 | 2020-01-20    |  3 | Data                |     1
---  19 | Lambert   | Manon    |          3 | 2022-05-16    |  3 | Data                |     1
---  20 | Costa     | Rafael   |          3 | 2023-09-04    |  3 | Data                |     1
---  21 | Dubois    | Elise    |          3 | 2024-04-22    |  3 | Data                |     1
---  24 | Girard    | Laura    |          4 | 2023-06-12    |  4 | Ressources Humaines |     3
---  23 | Ndiaye    | Ousmane  |          4 | 2021-08-30    |  4 | Ressources Humaines |     3
---  22 | Perrin    | Sophie   |          4 | 2016-02-29    |  4 | Ressources Humaines |     3
---  26 | Ferrari   | Giulia   |          5 | 2020-09-07    |  5 | Comptabilité        |     3 



SELECT * FROM employe
JOIN service ON employe.service_id=service.id
ORDER BY employe.nom;

--- id |    nom    |  prenom  | service_id | date_embauche | id |         nom         | etage 
--- ---+-----------+----------+------------+---------------+----+---------------------+-------
--- 15 | Benali    | Nadia    |          3 | 2018-09-03    |  3 | Data                |     1
---  9 | Ben Salem | Mehdi    |          2 | 2019-04-08    |  2 | Conseil             |     2
--- 27 | Blanchard | Nicolas  |          5 | 2022-01-10    |  5 | Comptabilité        |     3
--- 34 | Bouaziz   | Yanis    |          7 | 2023-03-06    |  7 | Commercial          |     1
--- 20 | Costa     | Rafael   |          3 | 2023-09-04    |  3 | Data                |     1
--- 32 | Da Silva  | Ines     |          7 | 2020-07-27    |  7 | Commercial          |     1
---  1 | Delcourt  | Anne     |          1 | 2015-03-09    |  1 | Direction           |     3
---  6 | Diallo    | Aïssatou |          2 | 2021-02-15    |  2 | Conseil             |     2
--- 21 | Dubois    | Elise    |          3 | 2024-04-22    |  3 | Data                |     1
--- 26 | Ferrari   | Giulia   |          5 | 2020-09-07    |  5 | Comptabilité        |     3
--- 17 | Fontaine  | Chloé    |          3 | 2020-01-20    |  3 | Data                |     1
--- 11 | Garnier   | Thomas   |          2 | 2020-10-19    |  2 | Conseil             |     2
--- 24 | Girard    | Laura    |          4 | 2023-06-12    |  4 | Ressources Humaines |     3
--- 14 | Haddad    | Sarah    |          2 | 2024-02-05    |  2 | Conseil             |     2
--- 10 | Kowalski  | Eva      |          2 | 2023-01-09    |  2 | Conseil             |     2
--- 19 | Lambert   | Manon    |          3 | 2022-05-16    |  3 | Data                |     1
---  8 | Lefevre   | Julie    |          2 | 2022-09-12    |  2 | Conseil             |     2
--- 31 | Leroy     | Antoine  |          7 | 2019-12-02    |  7 | Commercial          |     1
---  2 | Mansouri  | Karim    |          1 | 2017-09-04    |  1 | Direction           |     3
---  7 | Marchetti | Paolo    |          2 | 2016-05-23    |  2 | Conseil             |     2
--- 33 | Meyer     | Clara    |          7 | 2022-08-22    |  7 | Commercial          |     1
--- 13 | Morel     | Lucas    |          2 | 2022-03-14    |  2 | Conseil             |     2
--- 23 | Ndiaye    | Ousmane  |          4 | 2021-08-30    |  4 | Ressources Humaines |     3
---  4 | Nguyen    | Linh     |          2 | 2020-06-01    |  2 | Conseil             |     2
--- 18 | Okonkwo   | David    |          3 | 2021-11-08    |  3 | Data                |     1
--- 22 | Perrin    | Sophie   |          4 | 2016-02-29    |  4 | Ressources Humaines |     3
---  3 | Petit     | Marc     |          2 | 2019-01-14    |  2 | Conseil             |     2
--- 35 | Renard    | Océane   |          7 | 2024-09-02    |  7 | Commercial          |     1
---  5 | Rousseau  | Camille  |          2 | 2018-11-05    |  2 | Conseil             |     2
--- 28 | Roy       | Amandine |          6 | 2018-03-19    |  6 | IT                  |     0
--- 25 | Schmitt   | Hugo     |          5 | 2017-10-02    |  5 | Comptabilité        |     3
--- 29 | Toure     | Ibrahim  |          6 | 2021-04-06    |  6 | IT                  |     0
--- 12 | Traoré    | Fatou    |          2 | 2021-06-07    |  2 | Conseil             |     2
--- 30 | Vidal     | Margaux  |          6 | 2023-11-13    |  6 | IT                  |     0
--- 


-- 2. Le nombre d'employé·e·s par service.

---Voici le nombre d'employés par sercice :
---       service       | nb_employes 
------------------------+-------------
--- Ressources Humaines |           3
--- IT                  |           4
--- Conseil             |          12
--- Data                |           6
--- Comptabilité        |           3
--- Commercial          |           5
--- Direction           |           2
---(7 rows)

SELECT s.nom AS service, COUNT(e.id) AS nb_employes
FROM service s
JOIN employe e ON e.service_id = s.id
GROUP BY s.id, s.nom;


--- 3. Le chiffre d'affaires total de la machine à café sur la période, en euros.

-- La machine a café a fait 904 euros de CA sur la période.

SELECT  SUM(prix_centimes)/100 AS "Total en Euros"  
FROM transaction_cafe;

-- 4. Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?

-- C'est l'espresso qui est la boisson la plus populaire chez adakor.
--  boisson   | count 
--------------+-------
-- espresso   |   431
-- chocolat   |   418
-- allonge    |   411
-- cappuccino |   400
-- the        |   396
--

SELECT boisson, COUNT(boisson) 
FROM transaction_cafe 
GROUP by boisson 
ORDER BY count DESC;



-- 5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.

-- Marc Petit est le plus dépensier avec 143 euros dépensés sur la période, et Clara Meyer est la moins dépensièrer sur la période avec 14 euros.

SELECT e.nom, e.prenom, ROUND((SUM(prix_centimes) /100),2) AS "Total en Euros"
FROM employe e
JOIN transaction_cafe t ON e.id = t.employe_id
GROUP BY e.nom, e.prenom
ORDER BY "Total en Euros" DESC;


--     nom    |  prenom  | Total en Euros 
--  Petit     | Marc     |         143.00
--  Weber     | Julien   |          28.00
--  Diallo    | Aïssatou |          27.00
--  Delcourt  | Anne     |          27.00
--  Dubois    | Elise    |          26.00
--  Blanchard | Nicolas  |          24.00
--  Leroy     | Antoine  |          24.00
--  Da Silva  | Ines     |          24.00
--  Bouaziz   | Yanis    |          23.00
--  Vidal     | Margaux  |          23.00
--  Garnier   | Thomas   |          23.00
--  Kowalski  | Eva      |          23.00
--  Perrin    | Sophie   |          23.00
--  Lambert   | Manon    |          23.00
--  Mansouri  | Karim    |          23.00
--  Lefevre   | Julie    |          22.00
--  Haddad    | Sarah    |          22.00
--  Rousseau  | Camille  |          22.00
--  Toure     | Ibrahim  |          22.00
--  Okonkwo   | David    |          22.00
--  Girard    | Laura    |          22.00
--  Renard    | Océane   |          22.00
--  Traoré    | Fatou    |          22.00
--  Fontaine  | Chloé    |          21.00
--  Nguyen    | Linh     |          21.00
--  Costa     | Rafael   |          20.00
--  Morel     | Lucas    |          20.00
--  Ferrari   | Giulia   |          20.00
--  Marchetti | Paolo    |          20.00
--  Roy       | Amandine |          19.00
--  Schmitt   | Hugo     |          19.00
--  Ndiaye    | Ousmane  |          19.00
--  Benali    | Nadia    |          18.00
--  Ben Salem | Mehdi    |          17.00
--  Meyer     | Clara    |          14.00



-- 6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. 
-- Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.

-- Il n'y a qu'un seul employé qui ressort: 

--  nom  | prenom | employe_id | nombre_cafés | nombre_jours | moyenne_par_jour 
-- ---+--------+------------+--------------+--------------+------------------
-- Petit | Marc   |          3 |          325 |           36 |             9.03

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
-- Toutes les boissons sont-elles pour elle ? 










--(Indice : personne ne boit 4 cappuccinos ET 3 chocolats ET 2 thés par jour. Hypothèse plausible : elle badge pour tout son open space. Une anomalie n'est pas une preuve.)
