use divvy;
go
select  distinct
        nd.end_station_name
      , nd.end_station_id
      , nd.end_lat
      , nd.end_lng
      , st.start_station_name
      , st.start_station_id
      , st.start_lat
      , st.start_lng
from    bike.divvy_tripdata  as nd
    join bike.divvy_tripdata as st
        on st.start_station_id = nd.end_station_id
where   st.source_table = '202412-divvy-tripdata'
        and st.start_station_name + st.start_station_id is not null
        and nd.source_table = '202412-divvy-tripdata'
        and nd.end_station_name + nd.end_station_id is not null;