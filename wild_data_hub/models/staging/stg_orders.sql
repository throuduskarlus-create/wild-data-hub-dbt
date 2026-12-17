with source as (
    select * from {{ source('jaffle', 'raw_orders') }}
),

cleaned as (
    select
        id          as order_id,
        user_id     as customer_id,
        order_date,
        status
    from source
)

select * from cleaned