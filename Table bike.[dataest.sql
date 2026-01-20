use divvy;
go
drop table if exists bike.[202512_divvy_tripdata];
go

create table bike.[202512_divvy_tripdata]
    (id int identity(1, 1) not null
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2(7) null
   , ended_at datetime2(7) null
   , start_station_name varchar(128) null
   , start_station_id varchar(128) null
   , end_station_name varchar(128) null
   , end_station_id varchar(128) null
   , start_lat decimal(10, 5) null
   , start_lng decimal(10, 5) null
   , end_lat decimal(10, 5) null
   , end_lng decimal(10, 5) null
   , member_casual varchar(32) null
   , source_table varchar(64) not null
   ,
   primary key clustered (id asc)
   with (pad_index = off, statistics_norecompute = off, ignore_dup_key = off, allow_row_locks = on, allow_page_locks = on, optimize_for_sequential_key = off) on [PRIMARY]) on [PRIMARY];
go

insert into bike.[202512_divvy_tripdata]
(
    ride_id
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
select  ride_id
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
      , 'dbo.202512_divvy_tripdata'
from    dbo.[202512_divvy_tripdata]
order by started_at;
