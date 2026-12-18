with source as (
    select * from {{ source('raw', 'suppliers') }}
),

renamed as (
    select
        supplier_id,
        trim(supplier_name) as supplier_name,
        lower(trim(contact_email)) as contact_email,
        contact_phone,
        country,
        city,
        rating as supplier_rating,
        lead_time_days,
        is_active,
        cast(contract_start_date as date) as contract_start_date
    from source
)

select * from renamed