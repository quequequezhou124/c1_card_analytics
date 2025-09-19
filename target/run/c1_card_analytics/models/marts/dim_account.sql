
  
    
    

    create  table
      "c1"."main_marts"."dim_account__dbt_tmp"
  
    as (
      select a.*, c.province, c.acquisition_channel, c.age_band, c.income_band
from "c1"."main_staging"."stg_accounts" a
left join "c1"."main_marts"."dim_customer" c
  on a.customer_id = c.customer_id
    );
  
  