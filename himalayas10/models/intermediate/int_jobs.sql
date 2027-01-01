SELECT distinct 
  title,
  id_guid,
  company_name,
  company_slug,
  company_logo,
  lien_candidature,
  type_remuneration,
  SALARY_PERIOD,
  MIN_SALARY,
  MAX_SALARY,
  CURRENCY,
  dlt_load_id,
  -- convertir en date puis en texte(to__char(...,'yyyymmdd')) afin de le convertir en nombre(to__number())  
  -- pour matcher avec la date_id dans la fact_table
  to_number(to_char(to_date(date_publication),'YYYYMMDD')) as date_publication ,
  to_number(to_char(to_date(date_expiration),'YYYYMMDD')) as date_expiration
from {{ ref('stg_jobs') }}