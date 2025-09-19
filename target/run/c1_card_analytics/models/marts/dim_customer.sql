
  
    
    

    create  table
      "c1"."main_marts"."dim_customer__dbt_tmp"
  
    as (
      select * from "c1"."main_staging"."stg_customers"
    );
  
  