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
:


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

SELECT s.nom AS service, COUNT(e.id) AS nb_employes
FROM service s
LEFT JOIN employe e ON e.service_id = s.id
GROUP BY s.id, s.nom;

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



--- 3. Le chiffre d'affaires total de la machine à café sur la période, en euros.

SELECT  SUM(prix_centimes)/100 AS "Total en Euros"  
FROM transaction_cafe;

---Total en Euros 
-------------------
---          904
---(1 row)

4. Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?
5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.
6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.

7. Pour la personne repérée en 6 : à quelles heures tire-t-elle ses cafés ? Toutes les boissons sont-elles pour elle ? (Indice : personne ne boit 4 cappuccinos ET 3 chocolats ET 2 thés par jour. Hypothèse plausible : elle badge pour tout son open space. Une anomalie n'est pas une preuve.)
