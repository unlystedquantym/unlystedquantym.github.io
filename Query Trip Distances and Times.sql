use divvy;
go
drop table if exists bike.trip_times_rates;
go
create table bike.trip_times_rates
    (id int not null
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , meters int null
   , trip_seconds int null
   , trip_ddhhmmss varchar(15) null
   , trip_rate decimal(18, 1) null
   , member_casual varchar(32) null
   , source_table varchar(64) not null
   , start_lat decimal(10, 5) null
   , start_lng decimal(10, 5) null
   , end_lat decimal(10, 5) null
   , end_lng decimal(10, 5) null
   , started_at datetime2(0) null
   , ended_at datetime2(0) null);
go
with coords
as (select  id
          , ride_id
          , rideable_type
          , started_at
          , ended_at
          , start_station_id
          , start_station_name
          , start_lat
          , start_lng
          , end_lat
          , end_lng
          , geography::Point(start_lat, start_lng, 4326) as start_pt
          , geography::Point(end_lat, end_lng, 4326)     as end_pt
          , member_casual
          , source_table
    from    bike.divvy_tripdata
    where   start_lat + start_lng + end_lat + end_lng is not null)
   , time_distance
as (select  coords.id
          , coords.ride_id
          , coords.rideable_type
          , cast(coords.start_pt.STDistance(coords.end_pt) as int) as meters
          , datediff(second, coords.started_at, coords.ended_at)   as trip_seconds
          , coords.member_casual
          , coords.source_table
          , coords.start_lat
          , coords.start_lng
          , coords.end_lat
          , coords.end_lng
          , coords.started_at
          , coords.ended_at
    from    coords)
   , rates
as (select  td.id
          , td.ride_id
          , td.rideable_type
          , cast(td.meters as int)                                                      as meters
          , td.trip_seconds
          , cast(td.trip_seconds / 86400 as varchar(3))                                 as trip_days
          , convert(varchar(8), dateadd(second, td.trip_seconds, 0), 114)               as trip_hhmmss
          , cast(td.meters / cast(td.trip_seconds as decimal(18, 2)) as decimal(18, 1)) as trip_rate
          , td.member_casual
          , td.source_table
          , td.start_lat
          , td.start_lng
          , td.end_lat
          , td.end_lng
          , td.started_at
          , td.ended_at
    from    time_distance as td)
insert into bike.trip_times_rates
(
    id
  , ride_id
  , rideable_type
  , meters
  , trip_seconds
  , trip_ddhhmmss
  , trip_rate
  , member_casual
  , source_table
  , start_lat
  , start_lng
  , end_lat
  , end_lng
  , started_at
  , ended_at
)
select  rates.id
      , rates.ride_id
      , rates.rideable_type
      , rates.meters
      , rates.trip_seconds
      , iif(rates.trip_days > 0, rates.trip_days + 'D ', '') + rates.trip_hhmmss
      , rates.trip_rate
      , rates.member_casual
      , rates.source_table
      , rates.start_lat
      , rates.start_lng
      , rates.end_lat
      , rates.end_lng
      , rates.started_at
      , rates.ended_at
from    rates;
