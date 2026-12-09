SELECT *
from {{ ref('fct_service_requests') }} WHERE resolution_seconds < 0