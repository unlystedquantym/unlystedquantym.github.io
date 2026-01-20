use divvy;
go
fadrop table if exists dbo.temp_buckets;
go
create table dbo.temp_buckets
    (id int identity(1, 1)
   , lo decimal(4, 1) not null
   , hi decimal(4, 1) not null);
go
declare @step decimal(4, 1) = -50;

while @step < 55
begin
    insert  dbo.temp_buckets
    (
        lo
      , hi
    )
    values
    (   @step       -- lo - decimal(4, 1)
      , @step + 5   -- hi - decimal(4, 1)
        );

    set @step += 5;
end;
go
select  id
      , lo
      , hi
from    dbo.temp_buckets;
