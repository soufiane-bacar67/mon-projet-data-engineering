select distinct 
   groupe_metier_key,
   metier,
  nombre_metier
from {{ ref('int_groupe_metier') }}
