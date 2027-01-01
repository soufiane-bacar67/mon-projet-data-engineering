with eclater as (
    select 
       gl.groupe_pays_key,
       gl.nombre_pays,
       trim(lower(s.value)) as pays_eligible
    from {{ ref('dim_groupe_location_restrictions') }} gl ,
       lateral split_to_table(pays_eligible,' | ') s
)
select 
  e.groupe_pays_key,
  l.pays_id,
  e.pays_eligible,
  case 
     when e.nombre_pays = 0 then null 
     else  1.0 / e.nombre_pays
  end as poids
from eclater e
left join {{ ref('dim_location_restrictions')}} l
  on e.pays_eligible = l.pays_eligible 
