with remuneration_cle as (
   select distinct 
     type_remuneration,
     salary_period,
     currency 
   from {{ ref('int_jobs') }}
)
select distinct
   {{dbt_utils.generate_surrogate_key(['type_remuneration','salary_period','currency'])}} as type_remuneration_key,
   nullif(TYPE_REMUNERATION,'') as type_remuneration,
   nullif(SALARY_PERIOD,'') as salary_period,
   nullif(CURRENCY,'') as currency 
from remuneration_cle