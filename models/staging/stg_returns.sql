with source as (
    select * from {{ source('raw', 'returns') }}
),

renamed as (
    select
        return_id,
        order_id,
        order_item_id,
        product_id,
        customer_id,
        cast(return_date as date) as return_date,
        return_reason,
        return_quantity,
        refund_amount,
        return_status,
        processing_fee
    from source
)

select * from renamed