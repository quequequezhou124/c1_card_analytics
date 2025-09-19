# Credit Risk Analytics with dbt

This dbt project models used SQL to analyze credit card data, focusing on approval metrics, delinquency, revolve behavior, and spend mix by MCC. The data pipeline is automized for new updates in data by running instructions below.
It is designed to provide KPIs for dashboards in Excel or BI tools. Below is an example for one month data:
![Dashboard Screenshot](./Dashboard.png)

---

## Project Structure
- `models/`
  - **staging models** (`stg_*`): clean raw source tables  
  - **dimension models** (`dim_*`): enriched customer/account attributes  
  - **fact models** (`fct_*`): key metrics (approval, activation & spend, delinquency & revolve)
- `seeds/`: reference data (if any)
- `analyses/`: exploratory queries
- `tests/`: data quality tests

---

## Key Outputs
- **fct_approval_metrics**: approval rates by day
- **fct_delinquency_and_revolve**: delinquency vs. revolving balance trends
- **mcc_spend_mix**: spend distribution by merchant category
- **activation_and_spend**: customer-level spend after activation

---

## How to Run
```bash
# Install dbt dependencies
dbt deps

# Build all models
dbt run

# Run data tests
dbt test

# (Optional) Serve docs locally
dbt docs generate
dbt docs serve
