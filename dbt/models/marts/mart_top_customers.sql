select
    c.customer_id,
    c.customer_name,
    c.region,
    sum(f.quantity) as total_units,
    sum(f.total_amount) as total_spent
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c
    on f.customer_id = c.customer_id
group by
    c.customer_id,
    c.customer_name,
    c.region
order by total_spent desc