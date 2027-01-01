with source as (
    select distinct 
      trim(lower(metier)) as metier
    from {{ ref('stg_categorie') }}

)
select 
  {{dbt_utils.generate_surrogate_key(['metier'])}} as metier_key,
  metier 
from source
