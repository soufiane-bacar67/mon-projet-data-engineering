-- avant de regrouper les groupes keys
-- pour les metiers qui pointent 
-- pour le même et unique offre 
-- cherchons d'abord les offres pour le même metier dans stg
-- (plusieur lignes pour une seule offre ( metier differents))
-- tables stg_jobs * tables stg_categorie

with offre_metier as (
    select distinct 
      j.id_guid as id_guid,
      j.title,
      trim(lower(c.metier)) as metier
    from {{ ref('stg_jobs') }} j
    left join {{ ref('stg_categorie')}} c
      on j._dlt_id = c._dlt_parent_id
),
combinaisons as (

     select distinct 
       id_guid,
       listagg(metier,' | ') within group (order by metier) as metier_libelle,
       count(metier ) as nombre_metier
     from offre_metier 
     group by 1
)
select distinct 
  {{ dbt_utils.generate_surrogate_key(['metier_libelle']) }} as groupe_metier_key,
  id_guid,
  metier_libelle as metier,
  nombre_metier
from combinaisons 
