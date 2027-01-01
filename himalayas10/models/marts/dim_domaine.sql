with domaine_distinct as (
    select distinct 
      lower(trim( DOMAINE )) as domaine_libelle
    from {{  ref('stg_parent_categories') }}
    where DOMAINE is not null
       
)

select 
  {{ dbt_utils.generate_surrogate_key(['domaine_libelle'])}} as domaine_key,
  domaine_libelle
from domaine_distinct