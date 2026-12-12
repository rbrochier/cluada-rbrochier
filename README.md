# Cluada — registre des visiteurs
 
Ajout d'un registre des visiteurs à la base de données **adakor** : qui vient, quand, voir quel employé, et pour quel motif.
 
Le projet contient une migration rejouable (`up` / `down`), un jeu de données de test et des requêtes d'exploitation.
 
## Prérequis
 
- [Docker](https://www.docker.com/) 
 
## Démarrage
 
Lancer la base PostgreSQL :
 
```bash
docker compose up -d
``` 
```bash
docker compose exec -T db psql -U ada -d adakor < adakor.sql
```
 
## Migrations
 
Créer les tables du registre :
 
```bash
docker compose exec -T db psql -U ada -d adakor -v ON_ERROR_STOP=1 < migration_up.sql
```
 
Les supprimer :
 
```bash
docker compose exec -T db psql -U ada -d adakor -v ON_ERROR_STOP=1 < migration_down.sql
```
 
La migration est rejouable: la séquence `up → down → up` s'exécute sans erreur. Le `down` supprime les éléments dans l'ordre inverse de leur création (`visite`, `visiteur`, puis le type `motif_visite`) et ne touche à aucune table qu'il n'a pas créée.
 
## Données de test
 
Remplir les tables avec 5 visiteurs et 10 visites :
 
```bash
docker compose exec -T db psql -U ada -d adakor < seed.sql
```
 
Le seed commence par vider les tables (`TRUNCATE`)
## Requêtes
 
Les requêtes d'exploitation sont dans `queries.sql` :
 
```bash
docker compose exec -T db psql -U ada -d adakor < queries.sql
```
 
## Structure de la base
 
Rajoute d'une entité (visiteurs_association.png)
 
| Table | Rôle |
|---|---|
| `visiteur` | les personnes extérieures : nom, prénom, société |
| `visite` | chaque passage : visiteur, employé rencontré, date, motif |
| `motif_visite` | type énuméré : `reunion`, `entretien`, `livraison`, `autre` |
 
## Contenu du dépôt
 
| Fichiers | Rôles |
|---|---|
| `docker-compose.yml` | configuration du conteneur PostgreSQL |
| `adakor.sql` | base de départ |
| `migration_up.sql` | création des tables du registre |
| `migration_down.sql` | suppression des tables du registre |
| `seed.sql` | données de test |
| `queries.sql` | requêtes d'exploitation |
| `rapport.md` | rapport du projet |
| `visiteurs_association.png` | schéma des tables |
 



 Les détails et réponsees aux questions de l'enquête sont  dans `rapport.md`.
 