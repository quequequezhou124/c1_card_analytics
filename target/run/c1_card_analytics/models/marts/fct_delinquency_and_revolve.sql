
  
    
    

    create  table
      "c1"."main_marts"."fct_delinquency_and_revolve__dbt_tmp"
  
    as (
      with month_end_bal as (
  select account_id,
         date_trunc('month', post_date) as month,
         sum(amount) as charges
  from "c1"."main_staging"."stg_transactions"
  group by 1,2
),
month_pay as (
  select account_id,
         date_trunc('month', post_date) as month,
         sum(amount) as payments
  from "c1"."main_staging"."stg_payments"
  group by 1,2
),
joined as (
  select coalesce(c.account_id,p.account_id) as account_id,
         coalesce(c.month, p.month) as month,
         coalesce(c.charges,0) as charges,
         coalesce(p.payments,0) as payments
  from month_end_bal c
  full outer join month_pay p
    on c.account_id=p.account_id and c.month=p.month
)
select month,
       count(*) filter (where charges > 0) as accounts_with_balance,
       count(*) filter (where charges > payments) as delinquent_30dpd_proxy,
       (count(*) filter (where charges > 0)) * 1.0 / nullif(count(*),0) as revolve_rate,
       (count(*) filter (where charges > payments)) * 1.0 / nullif(count(*),0) as delinquency_rate_30dpd
from joined
group by 1
order by 1
    );
  
  