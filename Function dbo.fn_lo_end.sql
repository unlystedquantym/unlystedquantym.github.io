use divvy;
go
drop function if exists dbo.fn_lo_end;
go
create function dbo.fn_lo_end
    (@temp float)
returns int
as
begin
    declare @x int = iif(@temp < 0, floor(@temp), ceiling(@temp));

    set @x = iif(@x = 0, 0, least(5 * (@x / 5), 5 * (@x / 5) + cast(5 * (@x / abs(@x)) as int)));
    return @x;
end;
go
select  dbo.fn_lo_end(-1.1);
select  dbo.fn_lo_end(0);
select  dbo.fn_lo_end(5.1);