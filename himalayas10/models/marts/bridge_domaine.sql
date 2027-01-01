with eclater as (
    select 
       g.groupe_domaine_key,
       g.nombre_domaine,
       trim(lower(s.value)) as domaine_libelle
    from {{ ref('dim_groupe_domaine') }} g,
         lateral split_to_table(g.groupe_domaine,' | ')s

)
select distinct 
  e.groupe_domaine_key,
  d.domaine_key,
  e.domaine_libelle,
  case 
     when e.nombre_domaine = 0 then null 
     else 1.0 / e.nombre_domaine 
  end as poids 
from eclater e
left join {{ ref('dim_domaine') }} d on e.domaine_libelle = d.domaine_libelle
