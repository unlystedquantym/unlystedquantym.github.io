use divvy;
go
drop table if exists dbo.weather;
go
create table dbo.weather
    (dates date primary key clustered not null
   , tavg decimal(4, 1) null
   , tmax decimal(4, 1) null
   , tmin decimal(4, 1) null
   , prcp decimal(4, 1) null
   , snow decimal(4, 1) null
   , day_of_week nvarchar(32) not null);
go
insert into dbo.weather
(
    dates
  , tavg
  , tmax
  , tmin
  , prcp
  , snow
  , day_of_week
)
select  DATE
      , cast(max(TAVG) as decimal(4, 1)) as TAVG
      , cast(max(TMAX) as decimal(4, 1)) as TMAX
      , cast(max(TMIN) as decimal(4, 1)) as TMIN
      , cast(max(PRCP) as decimal(4, 1)) as PRCP
      , cast(max(SNOW) as decimal(4, 1)) as SNOW
      , datename(weekday, DATE)          as day_of_week
from    dbo.ChicagoWeather
group by DATE
order by DATE;
go
update  dbo.weather
set tavg = (tmax + tmin) / 2
where   tavg is null;
go
select  dates
      , tavg
      , tmax
      , tmin
      , prcp
      , snow
      , day_of_week
from    dbo.weather;
