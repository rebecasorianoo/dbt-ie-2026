with source as (
    select * from {{ source('raw', 'customers') }}
),

renamed as (
    select
        customer_id,
        trim(first_name) as first_name,
        trim(last_name) as last_name,
        lower(trim(email)) as email,
        phone,
        age,
        gender,
        country,
        state,
        city,
        cast(registration_date as date) as registration_date,
        customer_segment,
        total_orders,
        total_spent,
        is_active
    from source
)

select * from renamed