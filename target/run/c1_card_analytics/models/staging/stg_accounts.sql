
  
    
    

    create  table
      "c1"."main_staging"."stg_accounts__dbt_tmp"
  
    as (
      with src as (
  select * from "c1"."main"."accounts"
)
select
  account_id,
  customer_id,
  trim(product) as product,
  cast(apr as double) as apr,
  cast(credit_limit as integer) as credit_limit,
  cast(opened_date as date) as opened_date,
  trim(status) as status
from src
    );
  
  