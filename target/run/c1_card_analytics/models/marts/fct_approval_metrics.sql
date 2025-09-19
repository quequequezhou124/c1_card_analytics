
  
    
    

    create  table
      "c1"."main_marts"."fct_approval_metrics__dbt_tmp"
  
    as (
      with a as (
  select date_trunc('day', auth_date) as d,
         count(*) as auth_cnt,
         sum(case when decision='APPROVED' then 1 else 0 end) as approved_cnt
  from "c1"."main_staging"."stg_authorizations"
  group by 1
)
select d,
       approved_cnt * 1.0 / nullif(auth_cnt,0) as approval_rate,
       auth_cnt, approved_cnt
from a
order by d
    );
  
  