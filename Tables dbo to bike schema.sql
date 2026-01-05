use divvy;
go
drop table if exists bike.[202412_divvy_tripdata];
go
create table bike.[202412_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
   , start_station_name varchar(128) null
   , start_station_id varchar(128) null
   , end_station_name varchar(128) null
   , end_station_id varchar(128) null
   , start_lat decimal(10,5) null
   , start_lng decimal(10,5) null
   , end_lat decimal(10,5) null
   , end_lng decimal(10,5) null
   , member_casual varchar(32) null
   , source_table varchar(64) not null) on [PRIMARY];
go
insert into bike.[202412_divvy_tripdata]
select  *
      , 'dbo.202412_divvy_tripdata'
from    dbo.[202412_divvy_tripdata];
go
drop table if exists bike.[202501_divvy_tripdata];
go
create table bike.[202501_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202501_divvy_tripdata]
select  *
      , 'dbo.202501_divvy_tripdata'
from    dbo.[202501_divvy_tripdata];
go
drop table if exists bike.[202502_divvy_tripdata];
go
create table bike.[202502_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202502_divvy_tripdata]
select  *
      , 'dbo.202501_divvy_tripdata'
from    dbo.[202502_divvy_tripdata];
go
drop table if exists bike.[202503_divvy_tripdata];
go
create table bike.[202503_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202503_divvy_tripdata]
select  *
      , 'dbo.202503_divvy_tripdata'
from    dbo.[202503_divvy_tripdata];
go
drop table if exists bike.[202504_divvy_tripdata];
go
create table bike.[202504_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202504_divvy_tripdata]
select  *
      , 'dbo.202504_divvy_tripdata'
from    dbo.[202504_divvy_tripdata];
go
drop table if exists bike.[202505_divvy_tripdata];
go
create table bike.[202505_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202505_divvy_tripdata]
select  *
      , 'dbo.202505_divvy_tripdata'
from    dbo.[202505_divvy_tripdata];
go
drop table if exists bike.[202506_divvy_tripdata];
go
create table bike.[202506_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202506_divvy_tripdata]
select  *
      , 'dbo.202506_divvy_tripdata'
from    dbo.[202506_divvy_tripdata];
go
drop table if exists bike.[202507_divvy_tripdata];
go
create table bike.[202507_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202507_divvy_tripdata]
select  *
      , 'dbo.202507_divvy_tripdata'
from    dbo.[202507_divvy_tripdata];
go
drop table if exists bike.[202508_divvy_tripdata];
go
create table bike.[202508_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202508_divvy_tripdata]
select  *
      , 'dbo.202508_divvy_tripdata'
from    dbo.[202508_divvy_tripdata];
go
drop table if exists bike.[202509_divvy_tripdata];
go
create table bike.[202509_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202509_divvy_tripdata]
select  *
      , 'dbo.202509_divvy_tripdata'
from    dbo.[202509_divvy_tripdata];
go
drop table if exists bike.[202510_divvy_tripdata];
go
create table bike.[202510_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202510_divvy_tripdata]
select  *
      , 'dbo.202510_divvy_tripdata'
from    dbo.[202510_divvy_tripdata];
go
drop table if exists bike.[202511_divvy_tripdata];
go
create table bike.[202511_divvy_tripdata]
    (id int identity(1, 1) primary key clustered
   , ride_id varchar(32) null
   , rideable_type varchar(32) null
   , started_at datetime2 null
   , ended_at datetime2 null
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
insert into bike.[202511_divvy_tripdata]
select  *
      , 'dbo.202511_divvy_tripdata'
from    dbo.[202511_divvy_tripdata];