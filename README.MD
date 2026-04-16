# dbt Transformation Pipeline

## Overview
A data transformation pipeline built with dbt modeling raw food delivery 
data into clean, analysis-ready tables. Analytics Engineers use dbt to 
sit between raw data and analysts — cleaning, modeling, and documenting 
so analysts query reliable tables instead of raw chaos.

## Pipeline Architecture
Seeds → Staging → Marts

**Seeds** — Raw CSV data loaded directly into DuckDB. No transformation, 
just source data representing customers, orders, and payments.

**Staging** — One model per source table. Light cleaning only — column 
renaming and type casting. Nothing else. Each model is a single source 
of truth for that entity.

**Marts** — Final analysis-ready tables combining and aggregating staging 
models. Built for business questions, not raw exploration.

## Models
| Model | Layer | Description |
|---|---|---|
| stg_customers | Staging | Cleans raw_customers — renames id to customer_id |
| stg_orders | Staging | Cleans raw_orders — renames id to order_id |
| stg_payments | Staging | Cleans raw_payments — renames id to payment_id, status to payment_status |
| fct_customer_orders | Marts | Joins all three staging models — customer order history and total spend |

## Tests
| Test | Column | Model | Status |
|---|---|---|---|
| unique | customer_id | stg_customers | ✅ Pass |
| not_null | customer_id | stg_customers | ✅ Pass |
| unique | order_id | stg_orders | ✅ Pass |
| not_null | order_id | stg_orders | ✅ Pass |
| not_null | customer_id | stg_orders | ✅ Pass |
| accepted_values | status | stg_orders | ✅ Pass |
| unique | payment_id | stg_payments | ✅ Pass |
| not_null | payment_id | stg_payments | ✅ Pass |
| accepted_values | payment_status | stg_payments | ✅ Pass |

## Lineage Graph
![Lineage Graph](lineagegraph.png)

## Tools
dbt | DuckDB | SQL

## How to Run
1. Install dependencies: `pip install dbt-core dbt-duckdb`
2. Navigate into the project: `cd jaffle_shop`
3. Load raw data: `dbt seed`
4. Run models: `dbt run`
5. Run tests: `dbt test`
6. View documentation: `dbt docs generate` then `dbt docs serve`