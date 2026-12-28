# Apple Retail Sales and Warranty Analysis

### End-to-End Data Analytics Project | Excel • SQL Server • Power BI

Analyzing **1 million+ retail sales records** to uncover business insights, evaluate product performance, understand warranty claim patterns, and explore revenue trends.

[![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](https://www.microsoft.com/en-us/microsoft-365/excel)
[![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Data Analytics](https://img.shields.io/badge/Data_Analytics-Project-blue?style=for-the-badge)](#project-overview)

[![Full Report](https://img.shields.io/badge/Full_Report-View_PDF-red?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](docs/full_report.pdf)
[![Project Summary](https://img.shields.io/badge/Project_Summary-View_PDF-blue?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](docs/project_summary.pdf)

> An independent data analytics learning project. Not affiliated with or endorsed by Apple.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Business Objectives](#business-objectives)
3. [Dataset Overview](#dataset-overview)
4. [Tools & Technologies](#tools--technologies)
5. [Key Business Findings](#key-business-findings)
6. [Power BI Dashboard Showcase](#power-bi-dashboard-showcase)
7. [Project Documentation](#project-documentation)
8. [Repository Structure](#repository-structure)
9. [Data Limitations](#data-limitations)
10. [Author](#author)

---

## Project Overview

This project focuses on analyzing Apple retail sales and warranty data to identify business trends, evaluate product performance, and investigate warranty claim patterns.

The analysis covers multiple products, categories, stores, and countries from January 2019 to August 2024.

Using Excel, SQL Server, and Power BI, I explored **20 business questions** and developed an interactive two-page dashboard to transform raw data into meaningful business insights.

## Business Objectives

- Analyze overall sales performance and revenue trends.
- Identify top-performing products and product categories.
- Evaluate sales contribution across countries and stores.
- Investigate warranty claim patterns across products and price ranges.
- Identify unusual warranty claim concentrations.
- Develop interactive dashboards to communicate business insights.
- Provide data-driven recommendations to support business decisions.

## Dataset Overview

The project uses five interconnected datasets.

| Dataset | Records |
|:---|---:|
| Sales | 1,040,191 |
| Warranty | 30,836 |
| Stores | 73 |
| Products | 64 |
| Category | 10 |

**Analysis Period:** January 2019 – August 2024

**Data Preparation:** The sales dataset is provided as a ZIP archive (`datasets/sales.zip`). Extract the file before loading it into the analysis environment.

## Tools & Technologies

| Tool | Purpose |
|:---|:---|
| Microsoft Excel | Initial data exploration, data checks, and formatting |
| Microsoft SQL Server | Data analysis using joins, CTEs, CASE statements, aggregations, and window functions |
| Microsoft Power BI | Data modeling, DAX calculations, interactive visualizations, and dashboard development |

### Technical Skills Demonstrated

- Data exploration and validation
- SQL querying and analytical problem-solving
- Joins, CTEs, and window functions
- Data aggregation and transformation
- Relational data modeling
- Business KPI analysis
- Interactive dashboard development
- Business insight generation

---

## Key Business Findings

The analysis produced several findings with potential business implications.

### 1. Warranty Claim Concentration in Specific Products

Products priced between **$100 and $500** had a warranty claim rate of **4.42%**, compared with **2.60%** for products priced above $500 (sales from 2020).

Further analysis identified nine products that accounted for:

- **5.3%** of sales.
- **33.7%** of sales with a warranty claim.

Excluding these nine products, the claim rate for the $100–$500 price range decreased from **4.42% to 2.22%**.

**Business Action:** Investigate these products first and review their warranty claim types.

### 2. High Revenue Dependence on Laptops

Laptops contributed **45.2% of total sales revenue in 2022**.

This indicates a significant dependence on one product category.

**Business Action:** Explore promotional opportunities for tablets and wearables while monitoring overall revenue performance.

### 3. Monthly Sales Decline in 2022

Monthly sales decreased from **$30.1 million in March to $15.4 million in August 2022**.

The decline also appeared in 2020 and 2023, but not clearly in 2019 or 2021.

**Business Action:** Test a May–August promotional offer on a small scale first, comparing sales against a similar group without the offer.

### 4. Geographical Sales Performance

The USA and Canada were the largest markets in 2022.

**Business Action:** Examine the factors contributing to their performance and identify opportunities in other markets.

### 5. Annual Revenue Trends

- **2022:** Highest annual revenue of $296.7 million.
- **2023:** Annual revenue of $159.2 million.

**Business Action:** Investigate the factors behind the change in annual revenue and monitor subsequent performance.

---

## Power BI Dashboard Showcase

The project includes two dashboard pages designed to provide an overview of business performance and deeper product-level insights.

### 1. Executive Sales Dashboard

Provides an overview of overall sales performance, revenue trends, and geographical contribution.

[![Executive Sales Dashboard](images/executive_dashboard.png)](images/executive_dashboard.png)

### 2. Product Analysis Dashboard

Focuses on product performance, sales quantities, product categories, and market contribution.

[![Product Analysis Dashboard](images/product_analysis.png)](images/product_analysis.png)

**Tip:** Click either dashboard image to view the original screenshot.

---

## Project Documentation

Explore the complete project analysis and supporting documentation.

| Document | Description |
|:---|:---|
| [Full Project Report (PDF)](docs/full_report.pdf) | Detailed 27-page project report |
| [Project Summary (PDF)](docs/project_summary.pdf) | Concise overview of the project and findings |
| [Dashboard Files](dashboard/) | Power BI dashboard documentation and files |
| [SQL Analysis](sql/) | SQL queries used for business analysis |
| [Dataset Files](datasets/) | Project datasets |

---

## Repository Structure

```text
apple-retail-sales-analysis/
│
├── datasets/
│   └── sales.zip
│
├── sql/
│   └── SQL analysis queries
│
├── dashboard/
│   └── Power BI dashboard PDF
│
├── images/
│   ├── executive_dashboard.png
│   └── product_analysis.png
│
├── docs/
│   ├── project_summary.pdf
│   └── full_report.pdf
│
└── README.md
```

---

## Data Limitations & Considerations

The following limitations were identified during the analysis:

- **Partial-year data:** 2024 contains limited data and should not be directly compared with complete years.
- **Geographical claim coverage:** Warranty claims appear in only 9 of the 35 countries, so geographical claim comparisons require caution.
- **Potential data-quality issue:** In Turkey, 98% of sales of the nine identified products have a warranty claim. This requires further investigation before drawing business conclusions.

These limitations are important when interpreting the findings and making business recommendations.

---

## Author

### Pathan Afridh Khan

**Aspiring Data Analyst**

Interested in transforming raw data into meaningful insights through data analysis, SQL, and business intelligence.

[![GitHub](https://img.shields.io/badge/GitHub-Afridh9014-181717?style=for-the-badge&logo=github)](https://github.com/Afridh9014)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/afridh-khan-pathan-365835342/)

---

**Thank you for exploring my project!**

If you find this project useful, feel free to ⭐ the repository.
