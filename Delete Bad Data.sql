use divvy;
go
select  ride_id
      , start_lat
      , start_lng
      , end_lat
      , end_lng
      , source_table
from    bike.divvy_tripdata
where   start_lat = cast(start_lat as int)
        or  start_lng = cast(start_lng as int)
        or  end_lat = cast(end_lat as int)
        or  end_lng = cast(end_lng as int);
go
begin tran;
delete  from bike.divvy_tripdata
where   start_lat = cast(start_lat as int)
        or  start_lng = cast(start_lng as int)
        or  end_lat = cast(end_lat as int)
        or  end_lng = cast(end_lng as int);
commit tran;
go
select  ride_id
      , start_lat
      , start_lng
      , end_lat
      , end_lng
from    bike.divvy_tripdata
where   start_lat + start_lng + end_lat + end_lng is null;
go
begin tran;
delete  from bike.divvy_tripdata
where   start_lat + start_lng is null
        or  end_lat + end_lng is null;
commit tran;
go

