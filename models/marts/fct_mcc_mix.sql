select date_trunc('month', post_date) as month,
       mcc,
       sum(amount) as spend
from {{ ref('stg_transactions') }}
group by 1,2
order by 1,2
