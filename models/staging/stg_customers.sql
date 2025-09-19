with src as (
  select * from {{ ref('customers') }}
)
select
  customer_id,
  cast(first_active_date as date) as first_active_date,
  upper(province) as province,
  trim(age_band) as age_band,
  trim(income_band) as income_band,
  trim(acquisition_channel) as acquisition_channel
from src
