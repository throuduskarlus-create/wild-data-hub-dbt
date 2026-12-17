with payments as (
    select * from {{ ref('stg_payments') }}
),

payment_methods as (
    select * from {{ ref('payment_methods') }}
)

select
    p.payment_id,
    p.order_id,
    p.payment_method,
    pm.libelle_fr,
    p.amount
from payments p
left join payment_methods pm
    on p.payment_method = pm.code