
  
    
    

    create  table
      "c1"."main_marts"."fct_mcc_mix__dbt_tmp"
  
    as (
      select date_trunc('month', post_date) as month,
       mcc,
       sum(amount) as spend
from "c1"."main_staging"."stg_transactions"
group by 1,2
order by 1,2
    );
  
  