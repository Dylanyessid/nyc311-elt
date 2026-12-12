
with service_requests as (
    SELECT * from {{ ref('stg_service_requests') }}
    
),

resolution as (
    SELECT *, date_diff('second', created_at, closed_at) as resolution_time_in_seconds
    FROM service_requests
),

final as (
    SELECT
        service_request_id,
        agency, 
        created_at,
        (created_at at time zone 'America/New_York')::date as created_date_ny,
        closed_at,
        (closed_at at time zone 'America/New_York')::date as closed_date_ny,        
        CASE 
            WHEN resolution_time_in_seconds IS NULL THEN NULL
            WHEN (resolution_time_in_seconds < -60) THEN TRUE
            ELSE FALSE
        END AS is_invalid_resolution,

        CASE
            WHEN resolution_time_in_seconds IS NULL THEN NULL               
            WHEN resolution_time_in_seconds >= -60
             AND resolution_time_in_seconds < 0   THEN 0                    
            WHEN resolution_time_in_seconds < -60 THEN NULL                 
            ELSE resolution_time_in_seconds       
        END AS resolution_seconds,
        complaint_type,
        descriptor,
        status,
        channel,
        borough, 
        city, 
        incident_zip, 
        incident_address,
        street_name, 
        location_type, 
        latitude, 
        longitude,   
        community_board, 
        council_district, 
        police_precinct, 
        bbl,
        updated_at,
        _ingested_at
    FROM resolution
)

select * from final