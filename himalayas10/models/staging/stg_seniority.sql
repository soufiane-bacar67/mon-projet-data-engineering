with source as (
    select * from {{ source('raw', 'jobs__seniority') }}
)
select 
  value as niveau_seniorite,
  _dlt_parent_id
from source 