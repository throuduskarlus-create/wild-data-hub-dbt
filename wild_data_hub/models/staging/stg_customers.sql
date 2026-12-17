with source as (
    select * from {{ source('jaffle', 'raw_customers') }}
),

cleaned as (
    select
        id          as customer_id,
        first_name,
        last_name
    from source
)

select * from cleaned