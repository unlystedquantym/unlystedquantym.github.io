use divvy;
go
drop table if exists bike.divvy_tripdata;
go
create table bike.divvy_tripdata
    (id int identity(1, 1) primary key clustered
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
insert into bike.divvy_tripdata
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
      , 'bike.202412_divvy_tripdata'
from    bike.[202412_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202501_divvy_tripdata'
from    bike.[202501_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202502_divvy_tripdata'
from    bike.[202502_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202503_divvy_tripdata'
from    bike.[202503_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202504_divvy_tripdata'
from    bike.[202504_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202505_divvy_tripdata'
from    bike.[202505_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202506_divvy_tripdata'
from    bike.[202506_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202507_divvy_tripdata'
from    bike.[202507_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202508_divvy_tripdata'
from    bike.[202508_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202509_divvy_tripdata'
from    bike.[202509_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202510_divvy_tripdata'
from    bike.[202510_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202511_divvy_tripdata'
from    bike.[202511_divvy_tripdata];
go
insert into bike.divvy_tripdata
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
      , 'bike.202512_divvy_tripdata'
from    bike.[202512_divvy_tripdata];
go
select  source_table
      , count(distinct ride_id) as rides
from    bike.divvy_tripdata
group by source_table
order by source_table;
go
select  datepart(year, ended_at)  as end_year
      , datepart(month, ended_at) as end_month
      , count(distinct ride_id)   as rides
from    bike.divvy_tripdata
group by datepart(year, ended_at)
       , datepart(month, ended_at)
order by end_year
       , end_month;
