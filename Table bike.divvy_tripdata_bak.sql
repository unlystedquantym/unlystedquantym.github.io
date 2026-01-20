use divvy;
go
create table bike.divvy_tripdata_bak
    (id int
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2(0) null
   , ended_at datetime2(0) null
   , start_station_name varchar(128) null
   , start_station_id varchar(128) null
   , end_station_name varchar(128) null
   , end_station_id varchar(128) null
   , start_lat decimal(10, 5) null
   , start_lng decimal(10, 5) null
   , end_lat decimal(10, 5) null
   , end_lng decimal(10, 5) null
   , member_casual varchar(32) null
   , source_table varchar(64) not null) on [PRIMARY];
go
insert into bike.divvy_tripdata_bak
(
    id
  , ride_id
  , rideable_type
  , started_at
  , ended_at
  , start_station_name
  , start_station_id
  , end_station_name
  , end_station_id
  , start_lat
  , start_lng
  , end_lat
  , end_lng
  , member_casual
  , source_table
)
select  id
      , ride_id
      , rideable_type
      , started_at
      , ended_at
      , start_station_name
      , start_station_id
      , end_station_name
      , end_station_id
      , start_lat
      , start_lng
      , end_lat
      , end_lng
      , member_casual
      , source_table
from    bike.divvy_tripdata;
