
  
    
    

    create  table
      "c1"."main_staging"."stg_authorizations__dbt_tmp"
  
    as (
      with src as (
  select * from "c1"."main"."authorizations"
)
select
  auth_id,
  account_id,
  cast(auth_ts as timestamp) as auth_ts,
  cast(amount as double) as amount,
  case
    when mcc in ('5411','5499') then 'Grocery'
    when mcc in ('5812','5814') then 'Restaurants'
    when mcc in ('5311') then 'Retail'
    else 'Other'
  end as mcc_cat,
  mcc,
  trim(merchant_country) as merchant_country,
  trim(decision) as decision,
  cast(auth_ts as date) as auth_date
from src
    );
  
  