with source as (
    select distinct
      trim(lower(pays_eligible)) as pays_eligible
    from {{ ref('stg_location_restrictions') }}
)
select 
  {{ dbt_utils.generate_surrogate_key(['pays_eligible'])}} as pays_id,
  pays_eligible
from source 