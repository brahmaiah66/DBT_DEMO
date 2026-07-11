WITH CTE AS (

select

to_timestamp(started_at) as STARTED_AT,
date(to_timestamp(started_at)) as DATE_STARTED_AT,
HOUR(to_timestamp(started_at)) as HOUR_started_AT,
{{DAY_TYPE('STARTED_AT')}} AS DAY_TYPE,


{{get_season('STARTED_AT')}} as station_OF_year


from
{{ source('demo','bike') }}
where STARTED_AT != 'started_at'
)

select * 
from CTE   

