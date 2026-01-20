use divvy;
go
drop table if exists dbo.hour_buckets;
go
declare @start time(3) = '00:00:00';
declare @end time(3) = dateadd(millisecond, 3599999, @start);

create table dbo.hour_buckets
    (id int identity(0, 1)
   , t_start time(3) not null
   , t_end time(3) not null);

while datepart(hour, @start) < 23
begin
    insert into dbo.hour_buckets
    (
        t_start
      , t_end
    )
    values
    (@start, @end);

    set @start = dateadd(hour, 1, @start);
    set @end = dateadd(millisecond, 3599999, @start);
end;
insert into dbo.hour_buckets
(
    t_start
  , t_end
)
values
(@start, @end);

go
select  id
      , t_start
      , t_end
from    dbo.hour_buckets;