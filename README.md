# Ad Hoc Sales Reporting (SQL + Python)

Answering 5 one-off business questions for an electronics retailer using
SQL (SQLite) and Python (pandas, matplotlib).

**Data:** 1,667 orders, 200 customers and 12 products from 2025, in 3 related tables.

## Key findings

| Request | From | Finding |
|---|---|---|
| Monthly sales trend | Sales Manager | Peak in November (€129.6k); February dropped to €29.3k because laptop sales almost stopped |
| Revenue by city | Regional Manager | Dublin = 57.7% of revenue, almost 3x Cork |
| Top products | Product Team | Laptops drive revenue; cheap accessories drive volume |
| Order values | Finance | Average €662 vs median €195; 6 orders over €10k flagged for review |
| Top customers | Marketing | Business customers = 82% of revenue; top customer may be misclassified as Consumer |

![Monthly revenue](charts/01_monthly_revenue.png)

## SQL skills used
JOINs across 3 tables, GROUP BY, subqueries, CTEs (WITH), window functions (SUM OVER), date functions

## Project structure
- `Ad_Hoc_Sales_Reporting.ipynb` – full analysis with charts and answers
- `sql/` – the SQL query for each request
- `charts/` – charts for each request
- `Data/` – the 3 source tables

## How to run
Open the notebook in Google Colab, upload the 3 files from `Data/` and run all cells.
