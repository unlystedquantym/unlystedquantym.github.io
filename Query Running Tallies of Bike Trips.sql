use divvy;
go
declare @total decimal(15, 5);
select  @total = count(distinct ride_id) / 100.00000
from    bike.divvy_tripdata;

select  x.lat
      , x.lng
      , x.rides
      , sum(x.rides) over (order by x.rides desc)          as running
      , cast(sum(x.rides) over (order by x.rides desc) / @total as decimal(5,2)) as runpercent
from
    (   select  cast(end_lat as decimal(15, 8)) as lat
              , cast(end_lng as decimal(15, 8)) as lng
              , count(distinct ride_id)         as rides
        from    bike.divvy_tripdata
        group by cast(end_lat as decimal(15, 8))
               , cast(end_lng as decimal(15, 8))) as x
group by x.lat
       , x.lng
       , x.rides
order by x.rides desc
       , x.lat
       , x.lng;
go
declare @total decimal(15, 5);
select  @total = count(distinct ride_id) / 100.00000
from    bike.divvy_tripdata;

select  x.lat
      , x.lng
      , x.rides
      , sum(x.rides) over (order by x.rides desc)          as running
      , cast(sum(x.rides) over (order by x.rides desc) / @total as decimal(5,2)) as runpercent
from
    (   select  cast(start_lat as decimal(15, 8)) as lat
              , cast(start_lng as decimal(15, 8)) as lng
              , count(distinct ride_id)         as rides
        from    bike.divvy_tripdata
        group by cast(start_lat as decimal(15, 8))
               , cast(start_lng as decimal(15, 8))) as x
group by x.lat
       , x.lng
       , x.rides
order by x.rides desc
       , x.lat
       , x.lng;
go