with offre_niveau as (
    select distinct
       j.id_guid,
       trim(lower(s.niveau_seniorite)) as niveau_seniorite
    from {{ ref('stg_jobs') }} j
    left join {{ ref('stg_seniority')}} s
       on j._dlt_id = s._dlt_parent_id
),
combinaison as (
    select distinct 
 
       id_guid,
       listagg(niveau_seniorite,' | ') within group (order by niveau_seniorite) as niveau_seniorite,
       count(niveau_seniorite) as nombre_seniorite
    from offre_niveau
    group by 1
)
select distinct 
  {{dbt_utils.generate_surrogate_key(['niveau_seniorite'])}} as groupe_seniorite_key,
  id_guid,
  niveau_seniorite,
  nombre_seniorite
from combinaison
