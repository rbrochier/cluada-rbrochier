


--- L'audit demandé par la direction
--- Requêtes obligatoires

1. La liste des employé·e·s avec le nom de leur service, triée par service puis par nom.

TRI PAR SERVICE
-- requête 1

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

TRI PAR NOM
-- requête 2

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

2. Le nombre d'employé·e·s par service.
-- requête 3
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

3. Le chiffre d'affaires total de la machine à café sur la période, en euros.
-- requête 4
La machine a café a fait 904,60 euros de CA sur la période.


4. Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?
-- requête 5
C'est l'espresso qui est la boisson la plus populaire chez adakor.


--  boisson   | count 
--------------+-------
-- espresso   |   431
-- chocolat   |   418
-- allonge    |   411
-- cappuccino |   400
-- the        |   396
--

5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.
-- requête 6
Marc Petit est le plus dépensier avec 143 euros dépensés sur la période, et Clara Meyer est la moins dépensière sur la période avec 14 euros.


--     nom    |  prenom  | Total en Euros 
--  Petit     | Marc     |         143.00
--  Weber     | Julien   |          28.00
--  Diallo    | Aïssatou |          27.00
--  Delcourt  | Anne     |          27.00


6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. 
-- requête 7
Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.

Il n'y a qu'un seul employé qui ressort: 

--  nom  | prenom | employe_id | nombre_cafés | nombre_jours | moyenne_par_jour 
-- ---+--------+------------+--------------+--------------+------------------
-- Petit | Marc   |          3 |          325 |           36 |             9.03


7. Pour la personne repérée en 6 : à quelles heures tire-t-elle ses cafés ?
-- requête 8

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
....


Toutes les boissons sont-elles pour elle ? 

Je ne pense pas quand je vois :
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

Je me dis que soit il prend un capuccinno pour quelqu'un d'autre 
ou bien quelqu'un lui subtilise sa carte.


8. Tous les badgeages effectués après 21h, triés par date. 
Observe les sens : des sorties tardives, c'est normal. Et le reste ?
-- requête 9

Il y'a des entrées suspectes et tardives.


9. Isole les entrées après 21h. Qui ? Quelle porte ? Quelles dates ?
Par l'entrée arriere, le 16,17, et 18 juin 2026.
-- requête 10


--   nom   | prenom |  porte  |  sens  | horodatage | id 
-- --------+--------+---------+--------+------------+----
--  Benali | Nadia  | arriere | entree | 2026-06-16 | 15
--  Benali | Nadia  | arriere | entree | 2026-06-17 | 15
--  Benali | Nadia  | arriere | entree | 2026-06-18 | 15


10. Cette personne était-elle censée être là ? 
Croise avec la table conge : liste les badgeages effectués par un·e employé·e pendant l'un de ses congés.
-- requête 11


Non Nadia Benali était censée être en CP sur ces dates là (entre le 15-06-2026 et mle 26-06-2026).


--   id  | employe_id |     horodatage      |  sens  |  porte  | id | employe_id | date_debut |  date_fin  | type 
-- ------+------------+---------------------+--------+---------+----+------------+------------+------------+------
--  2999 |         15 | 2026-06-16 21:47:05 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP
--  3095 |         15 | 2026-06-17 21:44:07 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP
--  3187 |         15 | 2026-06-18 21:49:21 | entree | arriere |  1 |         15 | 2026-06-15 | 2026-06-26 | CP

11. Le badge a aussi servi à la machine à café ces soirs-là. Prouve-le.
-- requête 12


--  id | employe_id | date_debut |  date_fin  | type |  id  | employe_id |     horodatage      | boisson  | prix_centimes 
-- ----+------------+------------+------------+------+------+------------+---------------------+----------+---------------
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1664 |         15 | 2026-06-16 22:35:48 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1665 |         15 | 2026-06-16 22:44:32 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1714 |         15 | 2026-06-17 22:37:47 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1715 |         15 | 2026-06-17 22:41:14 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1767 |         15 | 2026-06-18 22:10:23 | espresso |            40
--   1 |         15 | 2026-06-15 | 2026-06-26 | CP   | 1768 |         15 | 2026-06-18 22:52:12 | espresso |            40


12. La question à 1 million : qui était physiquement présent·e ces soirs-là ? 
Le badge de la porte peut s'emprunter…
mais on vient en voiture avec son propre badge de parking. 
Croise les accès parking avec les horaires des badgeages suspects.
-- requête 13

Observation : le badge parking de Julien Weber (employé n°16) enregistre
une entrée vers 21h30 et une sortie vers 23h30 les 16, 17 et 18 juin.
Ces horaires encadrent les badgeages de porte du badge de Nadia Benali :
Heures de badgeage au niveau de la porte arrière :

    -- 2026-06-16 21:47:05
    -- 2026-06-17 21:44:07
    -- 2026-06-18 21:49:21

Heures d'utilisation de la machine à café pendant ces horaires de passages tardifs:

    -- 2026-06-16 22:35:48 
    -- 2026-06-16 22:44:32 
    -- 2026-06-17 22:37:47 
    -- 2026-06-17 22:41:14 
    -- 2026-06-18 22:10:23
    -- 2026-06-18 22:52:12 

Julien Weber était présent ces soirs-là.


13. Vérifie ton hypothèse : la personne suspectée a-t-elle badgé à une porte avec son propre badge ces soirs-là ? 
Non Julien Weber n'a pas badgé aux portes sur ces soirs là.
-- requête 14


--  employe_id |     horodatage      |  sens  |   porte    |  nom   | prenom  
-- ------------+---------------------+--------+------------+--------+---------
--          15 | 2026-06-16 21:47:05 | entree | arriere    | Benali | Nadia
--          15 | 2026-06-17 21:44:07 | entree | arriere    | Benali | Nadia
--          23 | 2026-06-17 22:34:31 | sortie | principale | Ndiaye | Ousmane
--          15 | 2026-06-18 21:49:21 | entree | arriere    | Benali | Nadia


Que faisait-elle les jours en question (ses badgeages en journée) ?
-- requête 15

--  employe_id |     horodatage      |  sens  |   porte    |  nom  | prenom 
-- ------------+---------------------+--------+------------+-------+--------
--          16 | 2026-06-16 09:09:31 | entree | principale | Weber | Julien
--          16 | 2026-06-16 12:22:48 | sortie | principale | Weber | Julien
--          16 | 2026-06-16 12:58:48 | entree | principale | Weber | Julien
--          16 | 2026-06-16 17:13:00 | sortie | principale | Weber | Julien
--          16 | 2026-06-17 09:55:55 | entree | principale | Weber | Julien
--          16 | 2026-06-17 12:31:52 | sortie | principale | Weber | Julien
--          16 | 2026-06-17 13:31:52 | entree | principale | Weber | Julien
--          16 | 2026-06-17 19:59:06 | sortie | principale | Weber | Julien
--          16 | 2026-06-18 08:40:14 | entree | principale | Weber | Julien
--          16 | 2026-06-18 19:17:27 | sortie | principale | Weber | Julien

-- requête 16

--  employe_id |     horodatage      |  boisson   |  nom  | prenom 
-- ------------+---------------------+------------+-------+--------
--          16 | 2026-06-16 14:45:00 | cappuccino | Weber | Julien
--          16 | 2026-06-16 15:02:55 | allonge    | Weber | Julien
--          16 | 2026-06-16 16:16:37 | the        | Weber | Julien
--          16 | 2026-06-17 09:00:56 | chocolat   | Weber | Julien
--          16 | 2026-06-17 10:10:44 | espresso   | Weber | Julien
--          16 | 2026-06-18 09:34:36 | the        | Weber | Julien


1. Complète le schéma entité-association fourni : ajoute une entité et une association (avec ses cardinalités et ses attributs). Photo de ton schéma papier ou export d'outil — au choix — dans un fichier schema-etendu (png/jpg/pdf). Justifie tes cardinalités en 2-3 phrases dans le rapport.

--Un visiteur visite au moins 1 fois (sinon il n'est jamais visiteur), mais peut revenir plusieurs fois pour d'autres visites.
--Par contre, un employe peut très bien ne jamais avoir de visiteur, mais il peut aussi en avoir plusieurs.


-- requête 17

prenom_visiteur | nom_visiteur | Employé visité 
-----------------+--------------+----------------
 Richard         | Brochier     |             15
 Léa             | Martin       |             16
 Robert          | Petit        |             15
 Linh            | Nguyen       |             18
 Laurent         | Garnier      |             25

 -- requête 18

  count | employe_id 
-------+------------
     3 |         15
     1 |          3
     1 |         34
     2 |         16
     1 |         25
     2 |         18