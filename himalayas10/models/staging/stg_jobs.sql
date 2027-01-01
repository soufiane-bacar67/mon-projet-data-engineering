with source as (
    select * from {{ source('raw', 'jobs') }}
)
SELECT distinct 
  title,
  GUID as id_guid,
  trim(lower(company_name)) as company_name,
  trim(lower(company_slug))as company_slug,
  company_logo,
  APPLICATION_LINK as lien_candidature,
  trim(lower(EMPLOYMENT_TYPE ))as type_remuneration,
  trim(lower(SALARY_PERIOD))as salary_period,
  MIN_SALARY,
  MAX_SALARY,
  trim(lower(CURRENCY))as currency,
  _DLT_ID,
  to_timestamp(PUB_DATE) as date_publication,
  to_timestamp(EXPIRY_DATE) as date_expiration,
  to_number(_dlt_load_id,20,8) as dlt_load_id

from source 