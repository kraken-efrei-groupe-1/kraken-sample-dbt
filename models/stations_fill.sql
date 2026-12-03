select
    station_id,
    name,
    bikes_available,
    docks_available,
    round(bikes_available * 1.0 / (bikes_available + docks_available), 2) as fill_rate
from {{ ref('stations') }}
where bikes_available + docks_available > 0
