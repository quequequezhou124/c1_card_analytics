
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select account_id
from "c1"."main_staging"."stg_accounts"
where account_id is null



  
  
      
    ) dbt_internal_test