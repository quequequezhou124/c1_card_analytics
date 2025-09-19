select a.*, c.province, c.acquisition_channel, c.age_band, c.income_band
from {{ ref('stg_accounts') }} a
left join {{ ref('dim_customer') }} c
  on a.customer_id = c.customer_id
