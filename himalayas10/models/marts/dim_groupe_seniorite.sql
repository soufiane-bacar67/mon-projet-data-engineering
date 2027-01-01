select distinct 
   groupe_seniorite_key,
   niveau_seniorite,
   nombre_seniorite
from {{ ref('int_groupe_seniority') }}