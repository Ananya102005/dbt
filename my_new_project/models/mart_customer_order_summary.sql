with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

customer_orders as (
    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        orders.order_id,
        orders.amount
    from customers
    left join orders on customers.customer_id = orders.customer_id
)
select
    customer_id,
    first_name,
    last_name,
    count(order_id) as number_of_orders,
    sum(amount) as total_amount_spent
from customer_orders
group by 1, 2, 3
order by 3