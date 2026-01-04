use divvy;
go
drop table if exists bike.divvy_tripdata;
go
create table bike.divvy_tripdata
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
   , start_station_name varchar(128) null
   , start_station_id varchar(128) null
   , end_station_name varchar(128) null
   , end_station_id varchar(128) null
   , start_lat decimal(18, 15) null
   , start_lng decimal(18, 15) null
   , end_lat decimal(18, 15) null
   , end_lng decimal(18, 15) null
   , member_casual varchar(32) null
   , source_table varchar(64) not null) on [PRIMARY];
go
insert into bike.divvy_tripdata
select  *
      , '202412-divvy-tripdata'
from    dbo.[202412-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202501-divvy-tripdata'
from    dbo.[202501-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202501-divvy-tripdata'
from    dbo.[202502_divvy_tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202503_divvy_tripdata'
from    dbo.[202503_divvy_tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202504_divvy_tripdata'
from    dbo.[202504_divvy_tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202505_divvy_tripdata'
from    dbo.[202505_divvy_tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202506_divvy_tripdata'
from    dbo.[202506_divvy_tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202507-divvy-tripdata'
from    dbo.[202507-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202508-divvy-tripdata'
from    dbo.[202508-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202509-divvy-tripdata'
from    dbo.[202509-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202510-divvy-tripdata'
from    dbo.[202510-divvy-tripdata];
go
insert into bike.divvy_tripdata
select  *
      , '202511-divvy-tripdata'
from    dbo.[202511-divvy-tripdata];