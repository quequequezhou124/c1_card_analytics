
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    auth_id as unique_field,
    count(*) as n_records

from "c1"."main_staging"."stg_authorizations"
where auth_id is not null
group by auth_id
having count(*) > 1



  
  
      
    ) dbt_internal_test