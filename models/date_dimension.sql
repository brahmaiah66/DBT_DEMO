WITH CTE AS (

select

to_timestamp(started_at) as STARTED_AT,
date(to_timestamp(started_at)) as DATE_STARTED_AT,
HOUR(to_timestamp(started_at)) as HOUR_started_AT,
CASE
WHEN DAYNAME(to_timestamp(started_at)) IN ('SAT','SUN')
THEN 'WEEKEND'
ELSE 'BUSINESSDAY'
END AS DAY_TYPE,
CASE WHEN MONTH(to_timestamp(started_at)) IN (12,1,2)
    THEN 'WINTER'
    WHEN MONTH(to_timestamp(started_at)) IN (3,4,5)
    THEN 'SPRING'
    WHEN MONTH(to_timestamp(started_at)) IN (6,7,8)
    THEN 'SUMMER'
    ELSE 'AUTUMN'
    END AS STATION_of_YEAR
    

from
{{ source('demo','bike') }}
where STARTED_AT != 'started_at'
)

select * 
from CTE   

