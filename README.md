# Apple Retail Sales and Warranty Analysis

An independent learning project using Excel, SQL Server and Power BI. It is not affiliated with Apple.

## Objective
Answer 20 business questions on store performance, product sales and warranty claims.

## Dataset
| Table | Rows |
| --- | --- |
| sales | 1,040,191 |
| warranty | 30,836 |
| stores | 73 |
| products | 64 |
| category | 10 |

Sales run from January 2019 to August 2024. `sales.csv` is zipped in `datasets/sales.zip`; unzip it before loading.

## Tools
- **Excel:** initial data checks and basic formatting
- **SQL Server:** joins, CTEs, CASE and window functions
- **Power BI:** two-page dashboard

## Key findings
- Nine products made 5.3% of sales but 33.7% of sales with a warranty claim (sales from 2020).
- Without them, the claim rate for products priced $100 to $500 falls from 4.42% to 2.22%.
- Laptops made 45.2% of 2022 sales revenue.
- The USA and Canada were the largest markets in 2022.
- Revenue peaked in 2022 at $296.7M and was $159.2M in 2023.

## Limitations
- 2024 is a partial year with very little data.
- Claims appear in only 9 of 35 countries, so compare locations with care.
- In Turkey, 98% of sales of the nine products have a claim, which may be a data problem.

## Dashboard
![Executive dashboard](images/executive_dashboard.png)
![Product analysis](images/product_analysis.png)

## Repository contents
- `datasets/` source data
- `sql/` SQL queries
- `dashboard/` dashboard PDF
- `images/` dashboard screenshots
- `docs/` business questions, [project summary](docs/project_summary.pdf) and [full report](docs/full_report.pdf)

## Author
Pathan Afridh Khan, Aspiring Data Analyst. [LinkedIn](https://www.linkedin.com/in/afridh-khan-pathan-365835342/)
