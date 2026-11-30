-- Customers with the highest total spending
select
    c.customer_id,
    c.customer_name,
    c.region,
    count(distinct f.order_id)                    as orders,
    sum(f.total_amount)                           as total_spending,
    rank() over (order by sum(f.total_amount) desc) as spending_rank
from {{ ref('fact_sales') }}   f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
group by c.customer_id, c.customer_name, c.region
order by total_spending desc
limit 10