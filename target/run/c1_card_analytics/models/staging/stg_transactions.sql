
  
    
    

    create  table
      "c1"."main_staging"."stg_transactions__dbt_tmp"
  
    as (
      with src as (
  select * from "c1"."main"."transactions"
)
select
  txn_id,
  account_id,
  cast(post_date as date) as post_date,
  cast(amount as double) as amount,
  case when is_refund = 1 then true else false end as is_refund,
  mcc
from src
    );
  
  