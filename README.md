# Analyse du marché de l'emploi avec Himalayas

## Objectif
Ce projet collecte des offres d'emploi depuis l'API Himalayas et les prépare
pour analyser le marché. Le pipeline est prévu pour tourner chaque jour.

## Architecture

    API Himalayas
         │  dlt (extraction et chargement)
         ▼
    Snowflake : données brutes
         │  dbt (transformation et tests)
         ▼
    staging → intermediate → marts

Airflow orchestre les étapes dans un conteneur Docker.

## Technologies

-- dlt : extraire et charger les données 
-- Snowflake : entrepôt de données 
-- dbt : transformer et tester 
-- Airflow : planifier et surveiller 
-- Docker Compose : lancer l'environnement 
-- GitHub Actions : CI/CD 

## Structure

    dags/            DAG Airflow et extraction
    himalayas10/     projet dbt
    .github/         workflow CI/CD
    Dockerfile       image Airflow + dlt + dbt
    docker-compose.yaml

## Prérequis
- Docker Desktop
- Un compte Snowflake
- Un profil dbt dans `~/.dbt/profiles.yml`

## Configuration
Créer un fichier `.env` à la racine (dans .gitignore) :

    DESTINATION__SNOWFLAKE__CREDENTIALS__HOST=
    DESTINATION__SNOWFLAKE__CREDENTIALS__USERNAME=
    DESTINATION__SNOWFLAKE__CREDENTIALS__PASSWORD=
    DESTINATION__SNOWFLAKE__CREDENTIALS__DATABASE=
    DESTINATION__SNOWFLAKE__CREDENTIALS__WAREHOUSE=
    DESTINATION__SNOWFLAKE__CREDENTIALS__ROLE=

## Lancement

    docker compose up --build -d

1. Ouvrir http://localhost:8080
2. Activer le DAG etl_himalayas10


## Le pipeline
1. "ingestion_load" : dlt extrait les offres et les charge dans Snowflake.
2. "dbt_transformation" : dbt vérifie la fraîcheur de la source 'jobs',
   puis construit et teste les modèles.

Planification : tous les jours à 2h00 UTC, avec 3 réessais espacés de 5 minutes.

## CI/CD
- CI : vérification du code Python avec Ruff et construction de l'image.
- CD : publication de l'image sur GitHub Container Registry depuis 'master'.

### Grain de la table de faits
`fact_jobs` contient **une ligne par offre d'emploi**. Elle porte les clés
vers l'entreprise, la date et les groupes (domaine, métier, pays,
séniorité), ainsi que les mesures de salaire (minimum et maximum).

### Le problème des valeurs multiples
Une offre peut avoir plusieurs domaines, métiers, pays ou niveaux de
séniorité. Les mettre directement dans `fact_jobs` créerait plusieurs
lignes par offre et casserait le grain.


Relation : `fact_jobs` → clé de groupe → bridge → dimension.
