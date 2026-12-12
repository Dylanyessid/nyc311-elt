


with source as (
    SELECT
    *   
    from {{ source('nyc311', 'service_requests') }}
),

renamed as (
    SELECT
    cast(unique_key as bigint) as service_request_id,
    
    cast(created_date as timestamp) at time zone 'America/New_York' as created_at,
    cast(updated_at as timestamptz) as updated_at,
    cast(closed_date as timestamp) at time zone 'America/New_York'  as closed_at,
    cast(resolution_action_updated_date as timestamp) at time zone 'America/New_York'  as resolution_updated_at,
    cast(_ingested_at as timestamptz) as _ingested_at,
    cast(_partition_date  as date) as  partition_date,
    cast(latitude as double) as latitude,
    cast(longitude as double) as longitude,
    address_type,
    agency,
    agency_name,
    bbl,
    complaint_type, 
    descriptor, 
    status, 
    borough, 
    city, 
    incident_zip, 
    incident_address, 
    street_name, 
    location_type, 
    resolution_description, 
    community_board, 
    council_district, 
    police_precinct, 
    open_data_channel_type as channel,
    _source_url as source_url 
    from source
),

deduplicated as (
    SELECT *, 
    row_number() over (partition by service_request_id order by  updated_at desc, _ingested_at desc) as rn
    FROM renamed
)

SELECT * exclude(rn) FROM deduplicated WHERE rn=1