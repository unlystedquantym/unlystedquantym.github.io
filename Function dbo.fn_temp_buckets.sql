use divvy;
go
drop function if exists dbo.fn_temp_buckets;
go
create function dbo.fn_temp_buckets
    (@tmp decimal(16, 8))
returns table
as
return
    select  concat('(', lo, '° to ', hi, '°)'), @ bux.id
    from    dbo.temp_buckets bux
    where   @tmp >= lo
            and @tmp <= hi;
go
select  dbo.fn_temp_buckets(-1);
