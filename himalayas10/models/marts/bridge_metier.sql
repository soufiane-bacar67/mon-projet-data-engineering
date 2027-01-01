with eclater as (
    select 
      groupe_metier_key,
      trim(lower(s.value)) as metier ,
      nombre_metier
    from {{ ref('dim_groupe_metier') }} gm,
    lateral split_to_table(metier,' | ') s

)
select 
  e.groupe_metier_key,
  m.metier_key,
  e.metier,
  case
    when e.nombre_metier = 0 then null 
    else 1.0/ e.nombre_metier
  end  as poids
from eclater e
left join {{ ref('dim_metier')}} m
    on m.metier = e.metier 