{{
    config(
        materialized='incremental',
        unique_key='order_id',
        partition_by={
            "field": "order_date",
            "data_type": "date",
            "granularity": "month"
        },
        cluster_by=["customer_id"]
    )
}}

with orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select
        order_id,
        sum(amount) as total_amount
    from {{ ref('stg_payments') }}
    group by order_id
)

select
    TO_HEX(MD5(CAST(o.order_id AS STRING))) as order_key,
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    p.total_amount
from orders o
left join payments p on o.order_id = p.order_id

{% if is_incremental() %}
    where o.order_date > (select max(order_date) from {{ this }})
{% endif %}