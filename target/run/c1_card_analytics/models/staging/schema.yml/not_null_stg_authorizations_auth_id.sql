
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select auth_id
from "c1"."main_staging"."stg_authorizations"
where auth_id is null



  
  
      
    ) dbt_internal_test