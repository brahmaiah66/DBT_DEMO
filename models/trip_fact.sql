WITH trips AS (

select
RIDE_ID,
RIDEABLE_TYPE,
date(to_timestamp(STARTED_AT)) as trip_date,
start_statio_id as start_station_id,
end_station_id,
member_CSUAL as member_CaSUAL,
timestampdiff(second,to_timestamp(ended_at) , to_timestamp(STARTED_AT)) as trip_duration_seconds

from {{source('demo','bike')}}

where ride_id != 'ride_id'


limit 10

)

select 
*
from trips