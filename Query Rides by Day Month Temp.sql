use divvy;
go
with rides_per_day
as (select  td.member_casual
          , datepart(month, td.ended_at)   as month_num
          , datepart(weekday, td.ended_at) as day_num
          , datename(weekday, td.ended_at) as day_of_week
          , cast(td.ended_at as date)      as cal_date
          , count(distinct td.id)          as rides
    from    bike.divvy_tripdata as td
    group by datepart(month, td.ended_at)
           , datepart(weekday, td.ended_at)
           , datename(weekday, td.ended_at)
           , cast(td.ended_at as date)
           , td.member_casual)
select  rd.member_casual
      , rd.month_num
      , rd.day_num
      , rd.day_of_week
      , rd.cal_date
      , cal.holiday
      , rd.rides
      , dbo.fn_lo_end(wea.tavg) as lo_avg
      , wea.tavg
      , dbo.fn_lo_end(wea.tmin) as lo_min
      , wea.tmin
      , dbo.fn_lo_end(wea.tmax) as lo_max
      , wea.tmax
from    rides_per_day as rd
    join dbo.weather  as wea
        on rd.cal_date = wea.dates
    join dbo.calendar as cal
        on cal.cal_date = rd.cal_date
order by lo_avg
       , wea.tavg
       , rd.day_num
       , rd.cal_date
       , rd.member_casual;