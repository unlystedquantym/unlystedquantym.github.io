use divvy;
go
drop table if exists members.trip_times_rates;
go
create table members.trip_times_rates
    (id int identity(1, 1)
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , meters int null
   , trip_seconds int null
   , trip_hhmmss varchar(15) null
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
insert into members.trip_times_rates
(
    ride_id
  , rideable_type
  , meters
  , trip_seconds
  , trip_hhmmss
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
select  ride_id
      , rideable_type
      , meters
      , trip_seconds
      , trip_hhmmss
      , trip_rate
      , member_casual
      , source_table
      , start_lat
      , start_lng
      , end_lat
      , end_lng
      , started_at
      , ended_at
from    bike.trip_times_rates
where   member_casual = 'member';
go
drop table if exists casuals.trip_times_rates;
go
create table casuals.trip_times_rates
    (id int identity(1, 1)
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , meters int null
   , trip_seconds int null
   , trip_hhmmss varchar(15) null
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
insert  casuals.trip_times_rates
(
    ride_id
  , rideable_type
  , meters
  , trip_seconds
  , trip_hhmmss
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
select  ride_id
      , rideable_type
      , meters
      , trip_seconds
      , trip_hhmmss
      , trip_rate
      , member_casual
      , source_table
      , start_lat
      , start_lng
      , end_lat
      , end_lng
      , started_at
      , ended_at
from    bike.trip_times_rates
where   member_casual = 'casual';