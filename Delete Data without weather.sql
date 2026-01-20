use divvy;
go
begin;
    with temp_range
    as (select  max(dates) as max_date
              , min(dates) as min_date
        from    dbo.weather)
    delete  td
    from    bike.divvy_tripdata as td
        left join temp_range    as tr
            on td.ended_at >= tr.min_date
               and  td.started_at <= tr.max_date
    where   least(tr.max_date, tr.max_date) is null;
end;
