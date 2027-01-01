with company_cle as (
   select distinct 
     company_name,
     company_slug,
     company_logo
   from {{ ref('int_jobs') }}
)
select distinct 
   {{dbt_utils.generate_surrogate_key(['company_name','company_slug'])}} as company_key,
   COMPANY_NAME,
   nullif(COMPANY_SLUG,'') as company_slug,
   nullif(COMPANY_LOGO,'')as company_logo

from company_cle