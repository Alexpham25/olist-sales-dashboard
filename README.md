# Olist Sales Performance Dashboard
Live dashboard: https://public.tableau.com/app/profile/hung.pham1822/viz/OlistSalesPerformanceDashboard_17985035227300

Sales Overview

## Business question
How is Olist's marketplace performing on sales, delivery and customer satisfaction, and where should it act first?

## Data
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce: ~100k orders, 9 linked tables, 2016–2018. Analysis covers delivered orders, Jan 2017 – Aug 2018 (incomplete months excluded). Money is in Brazilian reais (R$).

## Tools
MySQL · Python (pandas, SQLAlchemy) · Tableau Public · GitHub Copilot

## Process
Loaded 8 CSV tables into MySQL with pandas (notebooks/02_load_mysql.ipynb)
Wrote 5 KPI queries in SQL (sql/)
Cleaned and joined the data in pandas and exported one table for Tableau (notebooks/03_clean_export.ipynb)
Built a 2-page dashboard in Tableau Public
Delivery & Reviews

## Key findings
- November 2017 was the strongest sales month: revenue reached R$987,765, about 52% higher than October’s R$648,248, consistent with Black Friday demand.
- Health & Beauty led category revenue: it generated approximately R$1.23 million, ahead of Watches & Gifts at about R$1.16 million and Bed & Bath Table at about R$1.02 million.
- Delivery performance varies by state: 8.1% of orders arrived late overall, rising to 23.9% in Alagoas (AL) and 19.7% in Maranhão (MA), states far from the São Paulo sellers.
- Only 3.0% of customers bought more than once (2,801 of 93,358), so customer retention is a major opportunity.
- Late delivery is associated with lower satisfaction: on-time orders averaged approximately 4.21/5 in review score, while late orders averaged approximately 2.55/5, a gap of about 1.66 points.
## Recommendations
- Prepare for peak-demand periods: increase inventory, carrier capacity, and warehouse staffing before November and Black Friday, using November 2017 as a planning benchmark.
- Prioritize high-revenue categories: use targeted inventory, promotion, and supplier-management plans for Health & Beauty, Watches & Gifts, and Bed & Bath Table.
- Improve delivery operations in high-late states: investigate carrier, warehouse, and route performance in AL and MA, and test partner or routing changes before expanding the approach to other underperforming states.
- Connect delivery recovery to review management: identify at-risk late orders early and provide proactive communication, refunds, or compensation, because late orders receive substantially lower review scores.
## Data cleaning decisions
- Used customer_unique_id rather than customer_id for repeat-customer analysis because customer_id can be newly assigned for an order, while customer_unique_id represents the actual customer.
Aggregated review scores by order_id using the mean so that the order-level Tableau table has one review value per order and does not multiply item-level rows during joins.
- Filtered the analysis to delivered orders for delivery and review KPIs because undelivered orders do not have a completed delivery date and can create misleading late-delivery calculations.
Excluded incomplete 2016 and 2018 periods and limited the monthly analysis to January 2017–August 2018, ensuring comparisons use complete or sufficiently complete monthly periods.

## How I used AI
I wrote the SQL, pandas and Tableau calculations myself, using Claude as a tutor. To practise checking AI output, I asked GitHub Copilot to write the repeat-customer query independently and compared it with mine: both returned 3.0%. I also validated every join by checking row counts (e.g. 110,197 item rows before and after adding reviews).

## How to run
Download the dataset from Kaggle into data/raw/
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
Create a .env file in the project folder with MYSQL_PASSWORD=...
Run the notebooks in order