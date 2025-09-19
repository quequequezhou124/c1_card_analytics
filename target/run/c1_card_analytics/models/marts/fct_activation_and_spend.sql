
  
    
    

    create  table
      "c1"."main_marts"."fct_activation_and_spend__dbt_tmp"
  
    as (
      with first_txn as (
  select account_id, min(post_date) as first_post_dt
  from "c1"."main_staging"."stg_transactions"
  group by 1
),
active_accounts as (
  select a.account_id, a.customer_id, a.opened_date,
         case when f.first_post_dt is not null then 1 else 0 end as is_active
  from "c1"."main_staging"."stg_accounts" a
  left join first_txn f on a.account_id=f.account_id
),
spend as (
  select account_id, sum(amount) as total_spend
  from "c1"."main_staging"."stg_transactions"
  group by 1
)
select aa.customer_id, aa.account_id, aa.opened_date, aa.is_active,
       coalesce(s.total_spend,0) as total_spend
from active_accounts aa
left join spend s using (account_id)
    );
  
  