with source as (
    select * from {{ source('raw', 'shipping') }}
),

renamed as (
    select
        order_id,
        carrier,
        tracking_number,
        shipping_method,
        shipping_cost,
        cast(ship_date as date) as ship_date,
        cast(estimated_delivery as date) as estimated_delivery_date,
        cast(actual_delivery as date) as actual_delivery_date,
        shipping_status,
        weight_kg
    from source
)

select * from renamed