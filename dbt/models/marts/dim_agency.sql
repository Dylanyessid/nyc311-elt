SELECT
    agency,
    arg_max(agency_name,created_at) as agency_name
from {{ref('stg_service_requests')}}
group by agency
