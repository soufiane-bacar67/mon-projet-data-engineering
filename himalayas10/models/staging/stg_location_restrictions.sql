with source as (
    select * from {{ source('raw', 'jobs__location_restrictions') }}
)
select 
  value as pays_eligible,
  _dlt_parent_id
from source 