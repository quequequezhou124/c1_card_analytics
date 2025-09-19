with src as (
  select * from "c1"."main"."payments"
)
select
  payment_id,
  account_id,
  cast(post_date as date) as post_date,
  cast(amount as double) as amount
from src