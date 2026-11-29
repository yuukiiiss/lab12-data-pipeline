with monthly_revenue as (
    select
        ym,
        sum(revenue) as total_revenue
    from {{ ref('mart_monthly_revenue') }}
    group by ym
),

revenue_comparison as (
    select
        ym,
        total_revenue,
        lag(total_revenue) over (
            order by ym
        ) as previous_month_revenue
    from monthly_revenue
)

select
    ym,
    total_revenue,
    previous_month_revenue,
    round(
        (
            (total_revenue - previous_month_revenue)
            / nullif(previous_month_revenue, 0)
        ) * 100,
        2
    ) as growth_percentage
from revenue_comparison
order by ym