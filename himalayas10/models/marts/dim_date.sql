with date as (
    {{dbt_utils.date_spine(
    datepart="day",
    start_date="cast('2020-01-01' as date)",
    end_date="cast('2038-01-01' as date)")}}
)
select 
   date_day,
   to_number(to_char(date_day,'YYYYMMDD')) as date_id,
   extract(year from date_day) as annee,
   extract(month from date_day) as mois,
   monthname(date_day) as mois_libelle,
   extract(day from date_day) as jour,
   dayname(date_day) as jour_libelle,
   extract(quarter from date_day) as semaine 

from date  