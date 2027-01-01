select distinct 
  groupe_pays_key,
  pays_eligible,
  nombre_pays
from {{ ref('int_groupe_location_restrictions') }}

