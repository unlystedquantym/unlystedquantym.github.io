use divvy;
go
drop table if exists bike.trip_deltas;
go
create table bike.trip_deltas
    (id int primary key
   , ride_id nvarchar(32) null
   , rad_start_lat decimal(18, 15) not null
   , rad_start_lng decimal(18, 15) not null
   , rad_end_lat decimal(18, 15) not null
   , rad_end_lng decimal(18, 15) not null);
go
with coords
as (select  id
          , ride_id
          , start_lat
          , start_lng
          , cast(radians(start_lat) as dec(18, 15)) as rad_start_lat
          , cast(radians(start_lng) as dec(18, 15)) as rad_start_lng
          , end_lat
          , end_lng
          , cast(radians(end_lat) as dec(18, 15))   as rad_end_lat
          , cast(radians(end_lng) as dec(18, 15))   as rad_end_lng
    from    bike.divvy_tripdata
    where   end_lat + end_lng is not null
            and start_lng + start_lng is not null)
insert into bike.trip_deltas
(
    id
  , ride_id
  , rad_start_lat
  , rad_start_lng
  , rad_end_lat
  , rad_end_lng
)
select  coords.id
      , coords.ride_id
      , coords.rad_start_lat
      , coords.rad_start_lng
      , coords.rad_end_lat
      , coords.rad_end_lng
from    coords;
go
select  id
      , ride_id
      , rad_start_lat
      , rad_start_lng
      , rad_end_lat
      , rad_end_lng
      , acos(rad_start_lat)
from    bike.trip_deltas;
