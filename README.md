# Ad Hoc Sales Reporting (SQL + Python)

Answering 5 one-off business questions from different teams at an electronics
retailer, using SQL (SQLite) and Python (pandas, matplotlib).

**Data:** 1,667 orders, 200 customers and 12 products from 2025, stored in 3 related tables.

## Key findings

| Request | From | Finding |
|---|---|---|
| Monthly sales trend | Sales Manager | Peak in November (€129.6k); February dropped to €29.3k because laptop sales almost stopped |
| Revenue by city | Regional Manager | Dublin = 57.7% of revenue, almost 3x Cork |
| Top products | Product Team | Laptops drive revenue; cheap accessories drive volume |
| Order values | Finance | Average €662 vs median €195; 6 orders over €10k flagged for review |
| Top customers | Marketing | Business customers = 82% of revenue; top customer may be misclassified as Consumer |

---

## Request 1 – Monthly sales trend
**From:** Sales Manager
**Question:** How did sales go month by month in 2025? Which were the best and worst months?

![Monthly revenue](charts/01_monthly_revenue.png)

**Answer:** Revenue grew through the year and peaked in November (€129.6k) and
December (€118.5k), in line with the holiday season. February was the weakest
month (€29.3k). The number of orders was similar to other months, but almost no
laptops were sold, and laptops are our highest-value products.
**Recommendation:** check whether laptops were out of stock in February.

SQL: [`sql/01_monthly_revenue.sql`](sql/01_monthly_revenue.sql)

---

## Request 2 – Revenue by city
**From:** Regional Manager
**Question:** Which cities bring in the most revenue?

![Revenue by city](charts/02_revenue_by_city.png)

**Answer:** Dublin brings in 57.7% of revenue (€636k), almost 3 times more than
Cork (20.4%). Galway, Limerick and Waterford together make up only about 22%.
The business depends heavily on Dublin, so there may be room to grow in other cities.

SQL: [`sql/02_revenue_by_city.sql`](sql/02_revenue_by_city.sql)

---

## Request 3 – Top products
**From:** Product Team
**Question:** What are our top 5 products by revenue and by units sold?

![Top products](charts/03_top_products.png)

**Answer:** Laptops lead by revenue: Laptop Air 13 (€341k) and Laptop Pro 14
(€270k) together make up over half of all revenue. By units sold, cheap
accessories lead: Wireless Mouse (728 units) and USB-C Hub (663).
**Recommendation:** bundle accessories with laptops.

SQL: [`sql/03_top_products.sql`](sql/03_top_products.sql)

---

## Request 4 – Order value and unusual orders
**From:** Finance
**Question:** What's our average order value, and are there any unusually large orders?

![Order values](charts/04_order_values.png)

**Answer:** The average order value is €662, but a typical order is much smaller
(median €195), because a few large laptop orders pull the average up. 6 orders
were over €10,000. The two biggest were 25 × Laptop Pro 14 (€32,475) and
30 × Laptop Air 13 (€26,970). These look like bulk business purchases and
should be reviewed by Finance.

SQL: [`sql/04_order_values.sql`](sql/04_order_values.sql)

---

## Request 5 – Top customers
**From:** Marketing
**Question:** Who are our top 10 customers, and how much revenue do they bring in?

![Top customers](charts/05_top_customers.png)

**Answer:** The top 10 customers bring in 29.4% of revenue, and 8 of them are
Business customers. Overall, 59 Business customers generate about 82% of
revenue (€902k). The #1 customer is listed as a Consumer but spent €45k across
just 5 orders, so they may be a business customer that was classified wrongly.
**Recommendation:** focus marketing on business customers, for example with a loyalty programme.

SQL: [`sql/05_top_customers.sql`](sql/05_top_customers.sql)

---

## SQL skills used
JOINs across 3 tables, GROUP BY, subqueries, CTEs (WITH), window functions
(SUM OVER), date functions (strftime)

## Project structure
- `Ad_Hoc_Sales_Reporting_.ipynb` – full analysis with code, charts and answers
- `sql/` – the SQL query for each request
- `charts/` – chart for each request
- `Data/` – the 3 source tables (orders, customers, products)

## How to run
Open `Ad_Hoc_Sales_Reporting_.ipynb` in Google Colab, upload the 3 files from
`Data/` and run all cells.
