# Telco Customer Churn Analysis

I built this project using the IBM Telco Customer Churn dataset (7,043 customers) to figure out why customers are leaving and what the company can do to keep them. I started by exploring and checking the data in SQL, cleaned it in Power Query, and built a 2-page interactive dashboard in Power BI.

## Tools Used
- **SQL:** Data quality checks, churn rate breakdowns, and segment analysis
- **Power Query:** Data cleaning and column formatting
- **Power BI & DAX:** Custom measures, calculated columns, and dashboard visuals

## Data Prep & Cleaning
- **Handled blank `TotalCharges` properly:** Found 11 rows where `TotalCharges` was empty. Instead of deleting them, I checked their `tenure` and saw all 11 were `0` (brand-new signups who hadn't received their first bill yet), so I kept all 7,043 records.
- **Made columns easier to read:** Converted `SeniorCitizen` from `0/1` to `No/Yes` in Power Query.
- **Created custom groups in DAX:** Grouped customer `tenure` into 6 buckets (`0-12 months` up to `61-72 months`) and combined `StreamingTV` and `StreamingMovies` into a single `Streaming_Status` column so the charts stay clean.

## Key Numbers & Findings
Out of **7,043 customers**, **1,869 left** (**26.54% churn rate**), which costs the company **$139,130.85** in lost monthly revenue (30.5% of total monthly bills).

- **New customers leave the fastest:** Nearly half (**47.44%**) of customers in their first 0–12 months churn. Once someone stays past 5 years (61–72 months), churn drops to **6.61%**.
- **No contract lock-in = high churn:** Month-to-month users leave at **42.71%**, while 2-year contract users barely leave (**2.83%**).
- **Electronic check friction:** Customers paying by electronic check churn at **45.29%**, which is almost 3x higher than people on automatic bank transfers (**16.71%**) or credit cards (**15.24%**).
- **Fiber optic & support gaps:** Fiber optic users (**41.89%**) and customers without Tech Support (**41.64%**) leave at much higher rates than DSL users (**18.96%**) or people with Tech Support (**15.17%**).
- **Higher monthly bills:** Churned customers paid **$74.44/month** on average, compared to **$61.27/month** for customers who stayed.
- **Senior citizens churn more:** Seniors leave at nearly double the rate of non-seniors (**41.68%** vs. **23.61%**).
- **Highest-risk combo:** Customers who have a Month-to-month contract, Fiber optic internet, and pay by Electronic check hit a **60.37% churn rate** (789 out of 1,307 customers).

| Churn Driver | Highest-Risk Group | Churn Rate |
| :--- | :--- | :---: |
| Tenure Group | 0–12 months | 47.44% |
| Payment Method | Electronic check | 45.29% |
| Contract Type | Month-to-month | 42.71% |
| Internet Service | Fiber optic | 41.89% |
| Senior Citizen | Yes | 41.68% |
| Tech Support | No | 41.64% |

## Dashboard Preview

### Page 1: Executive Overview
![Executive Overview](page1_executive_overview.png)

### Page 2: Customer Insights
![Customer Insights](page2_customer_insights.png)

## What the Company Should Do
1. **Move month-to-month users to yearly plans:** Offer a small discount or free add-on if they switch to a 1-year or 2-year contract.
2. **Focus on the first 90 days:** Check in with new customers early during their first year, since almost half of them drop off before month 12.
3. **Include Tech Support with Fiber optic plans:** Fiber optic users pay the highest bills and leave the most—bundling free or low-cost Tech Support can fix a big pain point.
4. **Push auto-pay over electronic checks:** Give a small monthly bill credit to customers who switch from manual electronic checks to automatic card or bank payments.
5. **Make billing simpler for seniors:** Offer clearer monthly bills and dedicated phone support for senior citizens.

## Files in This Repo
- `telco_churn_analysis-v2.sql` — All SQL queries used for data checks and analysis
- `telco_customer_churn_report.pbix` — Power BI dashboard file
- `telco_customer_churn_report.pdf` — PDF export of both dashboard pages
- `telco_customer_data.csv` — Dataset used for the project