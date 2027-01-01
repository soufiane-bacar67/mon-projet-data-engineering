with source as (
    select * from {{ source('raw', 'jobs__parent_categories') }}
)
select 
  value as domaine ,
  _dlt_parent_id
from source 