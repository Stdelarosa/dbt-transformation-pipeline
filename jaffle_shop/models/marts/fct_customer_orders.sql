with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select * from {{ ref('stg_payments') }}
),

order_totals as (
    select
        order_id,
        sum(amount) as total_paid,
        max(payment_status) as payment_status
    from payments
    group by order_id
),

final as (
    select
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        count(o.order_id) as total_orders,
        sum(o.amount) as total_order_value,
        min(o.order_date) as first_order_date,
        max(o.order_date) as most_recent_order_date
    from customers c
    left join orders o on c.customer_id = o.customer_id
    group by c.customer_id, c.first_name, c.last_name, c.email
)

select * from final