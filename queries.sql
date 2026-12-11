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

SELECT e.nom, e.prenom, employe_id, boisson, horodatage
FROM transaction_cafe t
JOIN employe e ON e.id = t.employe_id
WHERE t.employe_id =3
AND e.nom ='Petit'
AND e.prenom='Marc';

--   nom  | prenom | employe_id |  boisson   |     horodatage      
-- -------+--------+------------+------------+---------------------
--  Petit | Marc   |          3 | the        | 2026-05-04 08:14:49
--  Petit | Marc   |          3 | the        | 2026-05-04 09:27:30
--  Petit | Marc   |          3 | chocolat   | 2026-05-04 09:32:51
--  Petit | Marc   |          3 | chocolat   | 2026-05-04 09:43:30
--  Petit | Marc   |          3 | espresso   | 2026-05-04 09:45:33
--  Petit | Marc   |          3 | chocolat   | 2026-05-04 09:56:14
--  Petit | Marc   |          3 | cappuccino | 2026-05-04 15:35:25
--  Petit | Marc   |          3 | cappuccino | 2026-05-04 15:54:26
--  Petit | Marc   |          3 | chocolat   | 2026-05-04 16:25:58
--  Petit | Marc   |          3 | chocolat   | 2026-05-04 16:32:33
--  Petit | Marc   |          3 | cappuccino | 2026-05-05 09:05:36
--  Petit | Marc   |          3 | allonge    | 2026-05-05 09:21:14
--  Petit | Marc   |          3 | cappuccino | 2026-05-05 10:01:49
--  Petit | Marc   |          3 | chocolat   | 2026-05-05 10:32:17
--  Petit | Marc   |          3 | espresso   | 2026-05-05 10:42:54
--  Petit | Marc   |          3 | the        | 2026-05-05 10:49:00
--  Petit | Marc   |          3 | cappuccino | 2026-05-05 14:00:02
--  Petit | Marc   |          3 | allonge    | 2026-05-05 14:38:43
--  Petit | Marc   |          3 | the        | 2026-05-05 14:43:37
--  Petit | Marc   |          3 | cappuccino | 2026-05-05 16:05:35
--  Petit | Marc   |          3 | the        | 2026-05-06 08:05:06
--  Petit | Marc   |          3 | allonge    | 2026-05-06 10:31:39
--  Petit | Marc   |          3 | the        | 2026-05-06 10:37:24
--  Petit | Marc   |          3 | espresso   | 2026-05-06 11:06:15
--  Petit | Marc   |          3 | the        | 2026-05-06 14:12:23
--  Petit | Marc   |          3 | the        | 2026-05-06 14:27:24
--  Petit | Marc   |          3 | chocolat   | 2026-05-06 14:52:10
--  Petit | Marc   |          3 | cappuccino | 2026-05-06 16:54:51
--  Petit | Marc   |          3 | allonge    | 2026-05-07 08:01:15
--  Petit | Marc   |          3 | espresso   | 2026-05-07 09:19:25
--  Petit | Marc   |          3 | chocolat   | 2026-05-07 09:45:25
--  Petit | Marc   |          3 | allonge    | 2026-05-07 10:02:23
--  Petit | Marc   |          3 | cappuccino | 2026-05-07 10:05:05
--  Petit | Marc   |          3 | the        | 2026-05-07 10:32:30
--  Petit | Marc   |          3 | espresso   | 2026-05-07 10:40:13
--  Petit | Marc   |          3 | espresso   | 2026-05-07 14:12:02
--  Petit | Marc   |          3 | the        | 2026-05-07 14:44:49
--  Petit | Marc   |          3 | allonge    | 2026-05-07 15:02:03
--  Petit | Marc   |          3 | espresso   | 2026-05-08 08:03:07
--  Petit | Marc   |          3 | espresso   | 2026-05-08 08:13:51
--  Petit | Marc   |          3 | the        | 2026-05-08 08:45:53
--  Petit | Marc   |          3 | the        | 2026-05-08 09:21:53
--  Petit | Marc   |          3 | cappuccino | 2026-05-08 09:34:07
--  Petit | Marc   |          3 | chocolat   | 2026-05-08 10:32:46
--  Petit | Marc   |          3 | espresso   | 2026-05-08 10:51:50
--  Petit | Marc   |          3 | chocolat   | 2026-05-08 11:02:16
--  Petit | Marc   |          3 | chocolat   | 2026-05-08 16:04:58
--  Petit | Marc   |          3 | chocolat   | 2026-05-11 09:47:29
--  Petit | Marc   |          3 | allonge    | 2026-05-11 10:12:24
--  Petit | Marc   |          3 | cappuccino | 2026-05-11 10:59:28
--  Petit | Marc   |          3 | the        | 2026-05-11 11:26:44
--  Petit | Marc   |          3 | cappuccino | 2026-05-11 11:47:29
--  Petit | Marc   |          3 | espresso   | 2026-05-11 14:11:27
--  Petit | Marc   |          3 | espresso   | 2026-05-11 14:12:58
--  Petit | Marc   |          3 | chocolat   | 2026-05-11 14:32:37
--  Petit | Marc   |          3 | allonge    | 2026-05-11 15:59:28
--  Petit | Marc   |          3 | chocolat   | 2026-05-11 16:32:15
--  Petit | Marc   |          3 | espresso   | 2026-05-12 08:07:06
--  Petit | Marc   |          3 | the        | 2026-05-12 08:54:28
--  Petit | Marc   |          3 | cappuccino | 2026-05-12 10:02:48
--  Petit | Marc   |          3 | allonge    | 2026-05-12 10:24:21
--  Petit | Marc   |          3 | allonge    | 2026-05-12 11:02:31
--  Petit | Marc   |          3 | allonge    | 2026-05-12 11:19:37
--  Petit | Marc   |          3 | chocolat   | 2026-05-12 14:01:21
--  Petit | Marc   |          3 | chocolat   | 2026-05-12 14:18:06
--  Petit | Marc   |          3 | allonge    | 2026-05-12 14:43:48
--  Petit | Marc   |          3 | cappuccino | 2026-05-12 15:09:00
--  Petit | Marc   |          3 | the        | 2026-05-13 09:52:33
--  Petit | Marc   |          3 | chocolat   | 2026-05-13 10:16:08
--  Petit | Marc   |          3 | cappuccino | 2026-05-13 11:17:01
--  Petit | Marc   |          3 | espresso   | 2026-05-13 11:31:14
--  Petit | Marc   |          3 | espresso   | 2026-05-13 14:23:31
--  Petit | Marc   |          3 | chocolat   | 2026-05-13 15:30:02
--  Petit | Marc   |          3 | espresso   | 2026-05-13 15:58:39
--  Petit | Marc   |          3 | allonge    | 2026-05-13 16:36:52
--  Petit | Marc   |          3 | chocolat   | 2026-05-13 16:52:40
--  Petit | Marc   |          3 | the        | 2026-05-15 09:36:59
--  Petit | Marc   |          3 | the        | 2026-05-15 10:12:27
--  Petit | Marc   |          3 | chocolat   | 2026-05-15 10:19:50
--  Petit | Marc   |          3 | allonge    | 2026-05-15 10:37:57
--  Petit | Marc   |          3 | allonge    | 2026-05-15 11:16:56
--  Petit | Marc   |          3 | allonge    | 2026-05-15 14:53:41
--  Petit | Marc   |          3 | cappuccino | 2026-05-15 15:07:56
--  Petit | Marc   |          3 | chocolat   | 2026-05-15 15:14:55
--  Petit | Marc   |          3 | allonge    | 2026-05-15 15:32:27
--  Petit | Marc   |          3 | cappuccino | 2026-05-18 08:12:22
--  Petit | Marc   |          3 | espresso   | 2026-05-18 09:37:40
--  Petit | Marc   |          3 | allonge    | 2026-05-18 09:51:27
--  Petit | Marc   |          3 | cappuccino | 2026-05-18 10:05:31
--  Petit | Marc   |          3 | allonge    | 2026-05-18 10:30:30
--  Petit | Marc   |          3 | espresso   | 2026-05-18 10:55:00
--  Petit | Marc   |          3 | chocolat   | 2026-05-18 11:32:15
--  Petit | Marc   |          3 | chocolat   | 2026-05-18 14:15:28
--  Petit | Marc   |          3 | allonge    | 2026-05-18 15:01:34
--  Petit | Marc   |          3 | cappuccino | 2026-05-18 15:13:01
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 08:20:20
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 09:25:52
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 09:36:47
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 10:56:07
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 11:02:43
--  Petit | Marc   |          3 | cappuccino | 2026-05-19 11:16:29
--  Petit | Marc   |          3 | the        | 2026-05-19 11:35:56
--  Petit | Marc   |          3 | allonge    | 2026-05-19 14:15:22
--  Petit | Marc   |          3 | espresso   | 2026-05-20 09:13:18
--  Petit | Marc   |          3 | espresso   | 2026-05-20 09:33:58
--  Petit | Marc   |          3 | allonge    | 2026-05-20 09:55:41
--  Petit | Marc   |          3 | the        | 2026-05-20 10:09:27
--  Petit | Marc   |          3 | allonge    | 2026-05-20 10:33:22
--  Petit | Marc   |          3 | espresso   | 2026-05-20 11:39:59
--  Petit | Marc   |          3 | espresso   | 2026-05-20 14:09:08
--  Petit | Marc   |          3 | espresso   | 2026-05-20 15:29:42
--  Petit | Marc   |          3 | the        | 2026-05-21 09:03:08
--  Petit | Marc   |          3 | chocolat   | 2026-05-21 09:56:12
--  Petit | Marc   |          3 | allonge    | 2026-05-21 10:09:08
--  Petit | Marc   |          3 | the        | 2026-05-21 10:29:39
--  Petit | Marc   |          3 | allonge    | 2026-05-21 10:33:11
--  Petit | Marc   |          3 | espresso   | 2026-05-21 11:38:49
--  Petit | Marc   |          3 | allonge    | 2026-05-21 14:09:57
--  Petit | Marc   |          3 | espresso   | 2026-05-21 15:50:27
--  Petit | Marc   |          3 | allonge    | 2026-05-21 16:11:27
--  Petit | Marc   |          3 | cappuccino | 2026-05-22 09:01:02
--  Petit | Marc   |          3 | cappuccino | 2026-05-22 09:06:19
--  Petit | Marc   |          3 | espresso   | 2026-05-22 09:45:25
--  Petit | Marc   |          3 | chocolat   | 2026-05-22 10:31:39
--  Petit | Marc   |          3 | allonge    | 2026-05-22 10:44:50
--  Petit | Marc   |          3 | cappuccino | 2026-05-22 10:55:36
--  Petit | Marc   |          3 | allonge    | 2026-05-22 11:24:13
--  Petit | Marc   |          3 | espresso   | 2026-05-22 14:04:23
--  Petit | Marc   |          3 | espresso   | 2026-05-22 15:15:52
--  Petit | Marc   |          3 | chocolat   | 2026-05-26 08:15:11
--  Petit | Marc   |          3 | allonge    | 2026-05-26 09:17:11
--  Petit | Marc   |          3 | espresso   | 2026-05-26 09:59:04
--  Petit | Marc   |          3 | chocolat   | 2026-05-26 10:10:41
--  Petit | Marc   |          3 | chocolat   | 2026-05-26 10:38:35
--  Petit | Marc   |          3 | cappuccino | 2026-05-26 11:29:01
--  Petit | Marc   |          3 | the        | 2026-05-26 14:18:31
--  Petit | Marc   |          3 | the        | 2026-05-26 14:41:03
--  Petit | Marc   |          3 | cappuccino | 2026-05-26 14:48:22
--  Petit | Marc   |          3 | espresso   | 2026-05-27 09:52:56
--  Petit | Marc   |          3 | espresso   | 2026-05-27 09:54:37
--  Petit | Marc   |          3 | allonge    | 2026-05-27 10:00:30
--  Petit | Marc   |          3 | espresso   | 2026-05-27 10:21:06
--  Petit | Marc   |          3 | cappuccino | 2026-05-27 10:41:24
--  Petit | Marc   |          3 | cappuccino | 2026-05-27 10:48:09
--  Petit | Marc   |          3 | chocolat   | 2026-05-27 14:15:37
--  Petit | Marc   |          3 | allonge    | 2026-05-27 14:17:51
--  Petit | Marc   |          3 | allonge    | 2026-05-27 14:23:56
--  Petit | Marc   |          3 | allonge    | 2026-05-27 16:54:19
--  Petit | Marc   |          3 | allonge    | 2026-05-28 08:07:38
--  Petit | Marc   |          3 | chocolat   | 2026-05-28 09:04:37
--  Petit | Marc   |          3 | cappuccino | 2026-05-28 09:17:08
--  Petit | Marc   |          3 | allonge    | 2026-05-28 10:03:24
--  Petit | Marc   |          3 | cappuccino | 2026-05-28 10:44:27
--  Petit | Marc   |          3 | espresso   | 2026-05-28 11:01:08
--  Petit | Marc   |          3 | espresso   | 2026-05-28 11:37:39
--  Petit | Marc   |          3 | espresso   | 2026-05-28 14:11:47
--  Petit | Marc   |          3 | cappuccino | 2026-05-28 14:20:51
--  Petit | Marc   |          3 | allonge    | 2026-06-01 08:43:15
--  Petit | Marc   |          3 | chocolat   | 2026-06-01 08:51:19
--  Petit | Marc   |          3 | allonge    | 2026-06-01 09:24:34
--  Petit | Marc   |          3 | cappuccino | 2026-06-01 09:25:11
--  Petit | Marc   |          3 | allonge    | 2026-06-01 10:20:11
--  Petit | Marc   |          3 | espresso   | 2026-06-01 11:09:21
--  Petit | Marc   |          3 | chocolat   | 2026-06-01 14:03:25
--  Petit | Marc   |          3 | espresso   | 2026-06-01 14:47:36
--  Petit | Marc   |          3 | espresso   | 2026-06-01 15:10:39
--  Petit | Marc   |          3 | cappuccino | 2026-06-01 16:01:04
--  Petit | Marc   |          3 | the        | 2026-06-02 08:24:08
--  Petit | Marc   |          3 | allonge    | 2026-06-02 09:23:33
--  Petit | Marc   |          3 | espresso   | 2026-06-02 11:09:48
--  Petit | Marc   |          3 | espresso   | 2026-06-02 11:16:47
--  Petit | Marc   |          3 | espresso   | 2026-06-02 11:20:43
--  Petit | Marc   |          3 | chocolat   | 2026-06-02 11:31:58
--  Petit | Marc   |          3 | the        | 2026-06-02 11:40:46
--  Petit | Marc   |          3 | allonge    | 2026-06-02 15:14:03
--  Petit | Marc   |          3 | cappuccino | 2026-06-02 15:44:40
--  Petit | Marc   |          3 | the        | 2026-06-03 08:29:02
--  Petit | Marc   |          3 | the        | 2026-06-03 09:59:50
--  Petit | Marc   |          3 | allonge    | 2026-06-03 09:59:56
--  Petit | Marc   |          3 | cappuccino | 2026-06-03 10:55:19
--  Petit | Marc   |          3 | cappuccino | 2026-06-03 11:01:03
--  Petit | Marc   |          3 | allonge    | 2026-06-03 14:18:36
--  Petit | Marc   |          3 | the        | 2026-06-03 15:01:31
--  Petit | Marc   |          3 | allonge    | 2026-06-03 15:49:55
--  Petit | Marc   |          3 | allonge    | 2026-06-04 08:08:20
--  Petit | Marc   |          3 | chocolat   | 2026-06-04 08:55:44
--  Petit | Marc   |          3 | the        | 2026-06-04 09:11:10
--  Petit | Marc   |          3 | chocolat   | 2026-06-04 10:32:02
--  Petit | Marc   |          3 | cappuccino | 2026-06-04 14:58:13
--  Petit | Marc   |          3 | chocolat   | 2026-06-04 15:03:48
--  Petit | Marc   |          3 | espresso   | 2026-06-04 15:39:11
--  Petit | Marc   |          3 | allonge    | 2026-06-04 15:42:32
--  Petit | Marc   |          3 | cappuccino | 2026-06-05 09:43:11
--  Petit | Marc   |          3 | cappuccino | 2026-06-05 10:30:02
--  Petit | Marc   |          3 | allonge    | 2026-06-05 11:03:07
--  Petit | Marc   |          3 | allonge    | 2026-06-05 11:45:28
--  Petit | Marc   |          3 | the        | 2026-06-05 14:38:59
--  Petit | Marc   |          3 | allonge    | 2026-06-05 14:46:36
--  Petit | Marc   |          3 | cappuccino | 2026-06-05 15:08:40
--  Petit | Marc   |          3 | cappuccino | 2026-06-05 16:16:55
--  Petit | Marc   |          3 | allonge    | 2026-06-05 16:30:44
--  Petit | Marc   |          3 | the        | 2026-06-05 16:39:54
--  Petit | Marc   |          3 | espresso   | 2026-06-08 08:42:02
--  Petit | Marc   |          3 | cappuccino | 2026-06-08 09:56:36
--  Petit | Marc   |          3 | allonge    | 2026-06-08 10:06:49
--  Petit | Marc   |          3 | allonge    | 2026-06-08 10:18:54
--  Petit | Marc   |          3 | chocolat   | 2026-06-08 11:10:19
--  Petit | Marc   |          3 | the        | 2026-06-08 14:25:10
--  Petit | Marc   |          3 | allonge    | 2026-06-08 14:47:09
--  Petit | Marc   |          3 | the        | 2026-06-08 14:55:16
--  Petit | Marc   |          3 | cappuccino | 2026-06-09 09:42:40
--  Petit | Marc   |          3 | allonge    | 2026-06-09 10:08:11
--  Petit | Marc   |          3 | allonge    | 2026-06-09 11:12:47
--  Petit | Marc   |          3 | cappuccino | 2026-06-09 11:13:17
--  Petit | Marc   |          3 | chocolat   | 2026-06-09 11:41:04
--  Petit | Marc   |          3 | allonge    | 2026-06-09 14:09:38
--  Petit | Marc   |          3 | chocolat   | 2026-06-09 14:24:16
--  Petit | Marc   |          3 | espresso   | 2026-06-09 14:41:25
--  Petit | Marc   |          3 | espresso   | 2026-06-10 08:41:02
--  Petit | Marc   |          3 | espresso   | 2026-06-10 09:02:38
--  Petit | Marc   |          3 | the        | 2026-06-10 10:41:20
--  Petit | Marc   |          3 | cappuccino | 2026-06-10 10:42:23
--  Petit | Marc   |          3 | the        | 2026-06-10 11:07:23
--  Petit | Marc   |          3 | the        | 2026-06-10 11:29:49
--  Petit | Marc   |          3 | allonge    | 2026-06-10 14:15:05
--  Petit | Marc   |          3 | allonge    | 2026-06-10 15:45:53
--  Petit | Marc   |          3 | espresso   | 2026-06-10 15:50:14
--  Petit | Marc   |          3 | allonge    | 2026-06-11 08:25:17
--  Petit | Marc   |          3 | cappuccino | 2026-06-11 09:22:02
--  Petit | Marc   |          3 | cappuccino | 2026-06-11 10:45:22
--  Petit | Marc   |          3 | cappuccino | 2026-06-11 10:52:42
--  Petit | Marc   |          3 | chocolat   | 2026-06-11 10:52:47
--  Petit | Marc   |          3 | cappuccino | 2026-06-11 10:58:49
--  Petit | Marc   |          3 | espresso   | 2026-06-11 14:43:00
--  Petit | Marc   |          3 | allonge    | 2026-06-11 14:44:35
--  Petit | Marc   |          3 | allonge    | 2026-06-11 15:48:13
--  Petit | Marc   |          3 | chocolat   | 2026-06-11 16:50:57
--  Petit | Marc   |          3 | the        | 2026-06-12 08:01:45
--  Petit | Marc   |          3 | allonge    | 2026-06-12 10:24:19
--  Petit | Marc   |          3 | the        | 2026-06-12 10:25:19
--  Petit | Marc   |          3 | espresso   | 2026-06-12 11:07:49
--  Petit | Marc   |          3 | chocolat   | 2026-06-12 11:45:02
--  Petit | Marc   |          3 | espresso   | 2026-06-12 14:09:24
--  Petit | Marc   |          3 | espresso   | 2026-06-12 14:48:37
--  Petit | Marc   |          3 | espresso   | 2026-06-12 15:13:00
--  Petit | Marc   |          3 | the        | 2026-06-12 15:25:30
--  Petit | Marc   |          3 | chocolat   | 2026-06-12 16:48:35
--  Petit | Marc   |          3 | cappuccino | 2026-06-15 08:03:39
--  Petit | Marc   |          3 | the        | 2026-06-15 09:14:19
--  Petit | Marc   |          3 | chocolat   | 2026-06-15 09:38:58
--  Petit | Marc   |          3 | the        | 2026-06-15 10:02:45
--  Petit | Marc   |          3 | cappuccino | 2026-06-15 10:57:43
--  Petit | Marc   |          3 | allonge    | 2026-06-15 11:41:12
--  Petit | Marc   |          3 | chocolat   | 2026-06-15 14:22:17
--  Petit | Marc   |          3 | the        | 2026-06-15 15:05:28
--  Petit | Marc   |          3 | espresso   | 2026-06-16 08:24:30
--  Petit | Marc   |          3 | espresso   | 2026-06-16 09:01:49
--  Petit | Marc   |          3 | the        | 2026-06-16 09:47:56
--  Petit | Marc   |          3 | allonge    | 2026-06-16 09:48:21
--  Petit | Marc   |          3 | espresso   | 2026-06-16 11:01:58
--  Petit | Marc   |          3 | espresso   | 2026-06-16 14:30:31
--  Petit | Marc   |          3 | the        | 2026-06-16 15:33:10
--  Petit | Marc   |          3 | chocolat   | 2026-06-16 15:47:42
--  Petit | Marc   |          3 | espresso   | 2026-06-17 09:25:36
--  Petit | Marc   |          3 | the        | 2026-06-17 10:01:37
--  Petit | Marc   |          3 | espresso   | 2026-06-17 10:13:08
--  Petit | Marc   |          3 | the        | 2026-06-17 10:50:49
--  Petit | Marc   |          3 | cappuccino | 2026-06-17 10:56:26
--  Petit | Marc   |          3 | chocolat   | 2026-06-17 11:16:18
--  Petit | Marc   |          3 | the        | 2026-06-17 11:48:24
--  Petit | Marc   |          3 | espresso   | 2026-06-17 14:00:00
--  Petit | Marc   |          3 | cappuccino | 2026-06-17 15:46:04
--  Petit | Marc   |          3 | espresso   | 2026-06-18 09:19:43
--  Petit | Marc   |          3 | allonge    | 2026-06-18 09:48:36
--  Petit | Marc   |          3 | chocolat   | 2026-06-18 10:45:35
--  Petit | Marc   |          3 | cappuccino | 2026-06-18 10:58:10
--  Petit | Marc   |          3 | cappuccino | 2026-06-18 11:58:34
--  Petit | Marc   |          3 | cappuccino | 2026-06-18 14:59:14
--  Petit | Marc   |          3 | espresso   | 2026-06-18 16:49:08
--  Petit | Marc   |          3 | the        | 2026-06-18 16:57:39
--  Petit | Marc   |          3 | cappuccino | 2026-06-19 08:05:35
--  Petit | Marc   |          3 | espresso   | 2026-06-19 09:13:11
--  Petit | Marc   |          3 | espresso   | 2026-06-19 09:50:21
--  Petit | Marc   |          3 | cappuccino | 2026-06-19 10:13:53
--  Petit | Marc   |          3 | espresso   | 2026-06-19 10:42:11
--  Petit | Marc   |          3 | the        | 2026-06-19 14:29:55
--  Petit | Marc   |          3 | allonge    | 2026-06-19 14:55:13
--  Petit | Marc   |          3 | cappuccino | 2026-06-19 15:12:11
--  Petit | Marc   |          3 | the        | 2026-06-19 15:17:39
--  Petit | Marc   |          3 | cappuccino | 2026-06-19 15:38:45
--  Petit | Marc   |          3 | allonge    | 2026-06-22 08:10:53
--  Petit | Marc   |          3 | allonge    | 2026-06-22 09:20:00
--  Petit | Marc   |          3 | espresso   | 2026-06-22 09:34:05
--  Petit | Marc   |          3 | allonge    | 2026-06-22 10:40:29
--  Petit | Marc   |          3 | cappuccino | 2026-06-22 11:08:03
--  Petit | Marc   |          3 | the        | 2026-06-22 14:59:14
--  Petit | Marc   |          3 | the        | 2026-06-22 15:39:31
--  Petit | Marc   |          3 | the        | 2026-06-22 16:13:10
--  Petit | Marc   |          3 | cappuccino | 2026-06-22 16:43:50
--  Petit | Marc   |          3 | the        | 2026-06-23 09:02:17
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 09:08:28
--  Petit | Marc   |          3 | the        | 2026-06-23 09:38:31
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 10:09:51
--  Petit | Marc   |          3 | cappuccino | 2026-06-23 10:44:59
--  Petit | Marc   |          3 | allonge    | 2026-06-23 11:36:49
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 11:50:59
--  Petit | Marc   |          3 | allonge    | 2026-06-23 14:07:35
--  Petit | Marc   |          3 | cappuccino | 2026-06-23 14:12:44
--  Petit | Marc   |          3 | chocolat   | 2026-06-24 09:15:53
--  Petit | Marc   |          3 | chocolat   | 2026-06-24 09:30:04
--  Petit | Marc   |          3 | the        | 2026-06-24 09:30:23
--  Petit | Marc   |          3 | chocolat   | 2026-06-24 09:47:19
--  Petit | Marc   |          3 | espresso   | 2026-06-24 11:00:33
--  Petit | Marc   |          3 | espresso   | 2026-06-24 14:00:51
--  Petit | Marc   |          3 | the        | 2026-06-24 14:37:41
--  Petit | Marc   |          3 | allonge    | 2026-06-24 14:38:02
--  Petit | Marc   |          3 | espresso   | 2026-06-24 16:34:23
--  Petit | Marc   |          3 | espresso   | 2026-06-25 09:15:09
--  Petit | Marc   |          3 | espresso   | 2026-06-25 09:23:57
--  Petit | Marc   |          3 | chocolat   | 2026-06-25 10:32:46
--  Petit | Marc   |          3 | the        | 2026-06-25 11:00:53
--  Petit | Marc   |          3 | the        | 2026-06-25 11:15:45
--  Petit | Marc   |          3 | the        | 2026-06-25 14:22:04
--  Petit | Marc   |          3 | chocolat   | 2026-06-25 15:12:59
--  Petit | Marc   |          3 | chocolat   | 2026-06-25 16:50:15

-- Toutes les boissons sont-elles pour elle ? 
-- Je ne pense pas quand je vois :
--  Petit | Marc   |          3 | cappuccino | 2026-05-04 15:35:25
--  Petit | Marc   |          3 | cappuccino | 2026-05-04 15:54:26

-- ou

--  Petit | Marc   |          3 | the        | 2026-06-23 09:02:17
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 09:08:28
--  Petit | Marc   |          3 | the        | 2026-06-23 09:38:31
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 10:09:51
--  Petit | Marc   |          3 | cappuccino | 2026-06-23 10:44:59
--  Petit | Marc   |          3 | allonge    | 2026-06-23 11:36:49
--  Petit | Marc   |          3 | chocolat   | 2026-06-23 11:50:59
--  Petit | Marc   |          3 | allonge    | 2026-06-23 14:07:35
--  Petit | Marc   |          3 | cappuccino | 2026-06-23 14:12:44

-- Je me dis que soit il prend un capuccinno pour quelqu'un d'autre 
-- ou bien quelqu'un lui subtilise sa carte.


-- 8. Tous les badgeages effectués après 21h, triés par date. 
-- Observe les sens : des sorties tardives, c'est normal. Et le reste ?

SELECT *
FROM badgeage
WHERE horodatage::time > '21:00'
ORDER BY horodatage;

-- Il y'a des entrées suspectes et tardives.


-- Isole les entrées après 21h. Qui ? Quelle porte ? Quelles dates ?
-- Par l'entrée arriere, le 16,17, et 18 juin 2026.

SELECT *
FROM badgeage
WHERE horodatage::time > '21:00'
AND sens = 'entree'
ORDER BY horodatage::date;


--   id  | employe_id |     horodatage      |  sens  |  porte  
-- ------+------------+---------------------+--------+---------
--  2999 |         15 | 2026-06-16 21:47:05 | entree | arriere
--  3095 |         15 | 2026-06-17 21:44:07 | entree | arriere
--  3187 |         15 | 2026-06-18 21:49:21 | entree | arriere


-- 10. Cette personne était-elle censée être là ? 
-- Croise avec la table conge : liste les badgeages effectués par un·e employé·e pendant l'un de ses congés.
-- Non cette personne était en CP sur ces dates là (entre le 15-06-2026 et mle 26-06-2026).


SELECT *
FROM badgeage b
JOIN conge c ON c.employe_id = b.employe_id
WHERE b.employe_id = 15
AND b.horodatage::date BETWEEN c.date_debut AND c.date_fin
ORDER BY horodatage::date;

--   id  | employe_id |     horodatage      |  sens  |  porte  | id | employe_id | date_debut |  date_fin  | type 
-- ------+------------+---------------------+--------+---------+----+------------+------------+------------+------
--  2999 |         15 | 2026-06-16 21:47:05 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP
--  3095 |         15 | 2026-06-17 21:44:07 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP
--  3187 |         15 | 2026-06-18 21:49:21 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP

-- 11. Le badge a aussi servi à la machine à café ces soirs-là. Prouve-le.

SELECT *
FROM conge c
JOIN transaction_cafe t ON t.employe_id = c.employe_id 
WHERE t.employe_id = 15
AND t.horodatage::date BETWEEN c.date_debut AND c.date_fin
ORDER BY t.horodatage::date;

--  id | employe_id | date_debut |  date_fin  | type |  id  | employe_id |     horodatage      | boisson  | prix_centimes 
-- ----+------------+------------+------------+------+------+------------+---------------------+----------+---------------
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1664 |         15 | 2026-06-16 22:35:48 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1665 |         15 | 2026-06-16 22:44:32 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1714 |         15 | 2026-06-17 22:37:47 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1715 |         15 | 2026-06-17 22:41:14 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1767 |         15 | 2026-06-18 22:10:23 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1768 |         15 | 2026-06-18 22:52:12 | espresso |            40


-- 12. La question à 1 million : qui était physiquement présent·e ces soirs-là ? 
-- Le badge de la porte peut s'emprunter…
-- mais on vient en voiture avec son propre badge de parking. 
-- Croise les accès parking avec les horaires des badgeages suspects.

SELECT employe_id, horodatage, sens, e.nom, e.prenom
FROM acces_parking a
JOIN employe e ON a.employe_id = e.id
WHERE horodatage::date BETWEEN '2026-06-16' AND '2026-06-18'
AND horodatage::time > '21:00'
ORDER BY horodatage ASC;


-- Julien Weber était présent ces soirs-là.



-- 13. Vérifie ton hypothèse : la personne suspectée a-t-elle badgé à une porte avec son propre badge ces soirs-là ? 
-- Que faisait-elle les jours en question (ses badgeages en journée) ?

