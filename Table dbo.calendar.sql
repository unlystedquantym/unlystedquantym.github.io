use divvy;
go
drop table if exists dbo.calendar;
go
create table dbo.calendar
    (cal_date date not null primary key
   , day_of_week nvarchar(16) not null
   , holiday tinyint not null
   , check (holiday in ( 0, 1 )));
go
with dates
as (select  distinct
            cast(started_at as date) as cal_date
    from    bike.divvy_tripdata
    union
    select  distinct
            cast(ended_at as date)
    from    bike.divvy_tripdata)
   , dates_days
as (select  d.cal_date
          , datename(weekday, d.cal_date) as day_of_week
          , format(d.cal_date, 'MMdd')    as MMdd
    from    dates as d)
insert into dbo.calendar
(
    cal_date
  , day_of_week
  , holiday
)
select  dd.cal_date
      , dd.day_of_week
      , iif(dd.MMdd in ( '0101', '0120', '0217', '0526', '0619', '0704', '0901', '1013', '1111', '1127', '1128', '1224', '1225' ), 1, 0) as holiday
from    dates_days as dd
order by dd.cal_date;
