with source as (
    select distinct 
       trim(lower(niveau_seniorite)) as niveau_seniorite
from {{ ref('stg_seniority')}}
)
select 
  {{ dbt_utils.generate_surrogate_key(['niveau_seniorite'])}} as seniorite_key,
  niveau_seniorite
from source 