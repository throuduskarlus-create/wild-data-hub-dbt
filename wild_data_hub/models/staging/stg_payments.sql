with source as (
    select * from {{ source('jaffle', 'raw_payments') }}
),

cleaned as (
    select
        id              as payment_id,
        order_id,
        payment_method,
        amount / 100    as amount
    from source
)

select * from cleaned