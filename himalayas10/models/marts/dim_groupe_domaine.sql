select distinct 
    groupe_domaine_key,
    groupe_domaine,
    nombre_domaine
from {{ ref('int_groupe_domaine') }}