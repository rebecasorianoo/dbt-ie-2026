with source as (
    select * from {{ source('raw', 'website_sessions') }}
),

renamed as (
    select
        session_id,
        customer_id,
        cast(session_date as timestamp) as session_started_at,
        device_type,
        browser,
        source as traffic_source,
        landing_page,
        page_views,
        session_duration_seconds,
        is_bounce,
        converted as is_converted,
        ip_address
    from source
)

select * from renamed