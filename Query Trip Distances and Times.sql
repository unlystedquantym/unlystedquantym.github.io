use divvy;
go
--declare @source geography = geography::Point(41.943631500000000, -88.00000000000000, 4326);
--declare @destination geography = geography::Point(41.973347640500000, -87.667855471400000, 4326);
--select  @source.STDistance(@destination) as Meters;
--select  @source.STDistance(@destination) / 1000 as Kilometers;
--select  @source.STDistance(@destination) / 1609.344 as Miles;
--with ll
--as (select  @source      as src
--          , @destination as dst)
--select  ll.src.STDistance(ll.dst) as meters
--from    ll;
--go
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
select  rates.id
      , rates.ride_id
      , rates.rideable_type
      , rates.meters
      , rates.trip_seconds
      , rates.trip_hhmmss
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