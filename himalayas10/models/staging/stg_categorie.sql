with source as (
    select *
    from {{ source('raw', 'jobs__categories') }}
)
select 
   value as metier,
   _dlt_parent_id
from source 