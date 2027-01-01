with offre_locations as (
    select distinct 
      j.id_guid as id_guid,
      trim(lower(loc.pays_eligible)) pays_eligible

    from {{ ref('stg_jobs') }} j
    left join {{ ref('stg_location_restrictions') }} loc
      on j._DLT_ID = loc._dlt_parent_id

),
concatenations as (
    select distinct
      id_guid,
      listagg(pays_eligible,' | ') within group(order by pays_eligible) as pays_eligible,
      count(pays_eligible) as nombre_pays
    from offre_locations
    group by 1

)
select distinct 
  {{ dbt_utils.generate_surrogate_key(['pays_eligible'])}} as groupe_pays_key,
  id_guid,
  pays_eligible,
  nombre_pays
from concatenations

