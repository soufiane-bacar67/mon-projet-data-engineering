-- construction de la table dim_groupe_domaine
-- eclater tout d'abord pour avoir une offre par domaine (categorie)
-- pour pouvoir combinaier une ensemble de domaine pour une offre
with source as (
    select distinct 
      j.title,
      j.id_guid,
      j.company_name,
      trim(pc.domaine) as domaine 

    from {{ ref('stg_jobs') }} j 
    left join {{ ref('stg_parent_categories') }} pc on j._DLT_ID = pc._dlt_parent_id

),
combinaisons as (
    select distinct 
      id_guid,
      listagg(lower(domaine),' | ') WITHIN GROUP (ORDER BY lower(domaine)) as groupe_domaine ,
      count(domaine) as nombre_domaine
    from source 
    group by id_guid
)
select distinct 
  {{ dbt_utils.generate_surrogate_key(['groupe_domaine'])}} as groupe_domaine_key,
  id_guid,
  groupe_domaine,
  nombre_domaine
from combinaisons