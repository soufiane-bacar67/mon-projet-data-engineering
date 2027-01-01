with eclater as (
    select distinct 
      g.groupe_seniorite_key,
      trim(lower(s.value)) as niveau_seniority,
      g.nombre_seniorite
    from {{ ref('dim_groupe_seniorite') }} g,
    lateral split_to_table(g.niveau_seniorite,' | ')s
)
select 
  e.groupe_seniorite_key,
  s.seniorite_key,
  e.niveau_seniority,
  case 
      when e.nombre_seniorite = 0 then null
      else 1.0 / e.nombre_seniorite
  end as poids 
from eclater e 
left join {{ ref('dim_seniorite') }} s
  on e.niveau_seniority = s.niveau_seniorite