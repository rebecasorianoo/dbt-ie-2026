with source as (
    select * from {{ source('raw', 'categories') }}
),

renamed as (
    select
        category_id,
        trim(category_name) as category_name,
        parent_category_id,
        description,
        is_active
    from source
)

select * from renamed