{{ config(
     materialized='incremental',
     unique_key='id_guid'
 ) }}
 
select 
  j.id_guid,
  j.title,
  coalesce(c.company_key,'-1') as company_key,
  coalesce(r.type_remuneration_key, '-1') as type_remuneration_key,
  j.MIN_SALARY,
  j.MAX_SALARY,
  dt.date_id,
  j.date_publication ,
  j.date_expiration,
  j.dlt_load_id,
  gd.groupe_domaine_key,
  gm.groupe_metier_key,
  gs.groupe_seniorite_key,
  gp.groupe_pays_key


from {{ ref('int_jobs') }} j 

left join {{ ref('dim_company') }} c
  on  j.company_name = c.company_name 
  and j.company_slug = c.company_slug



left join {{ ref('dim_type_remuneration') }} r 
  on  j.type_remuneration = r.type_remuneration
  and j.salary_period = r.salary_period
  and j.currency = r.currency 

left join {{ ref('dim_date') }} dt 
  on  j.date_publication = dt.date_id

--left join {{ ref('dim_date') }} dt
--  on j.date_expiration = dt.date_id


left join {{ ref('int_groupe_location_restrictions') }} gp 
  on j.id_guid = gp.id_guid

left join {{ ref('int_groupe_seniority') }} gs 
  on j.id_guid = gs.id_guid

left join {{ ref('int_groupe_domaine') }} gd
  on j.id_guid = gd.id_guid

left join {{ ref('int_groupe_metier') }} gm
  on j.id_guid = gm.id_guid


{% if is_incremental() %}

where j.dlt_load_id > ( select max(dlt_load_id) from {{ this }} )
{% endif %}







  