# SADC HIV 95–95–95 Analysis (Google Data Analytics Capstone)

## Project Overview

This project evaluates progress toward the **UNAIDS 95–95–95 HIV treatment targets** across the **Southern African Development Community (SADC)** from **2010 to 2023**. The analysis focuses on the HIV treatment cascade—diagnosis, ART coverage, and viral load suppression—highlighting gaps, trends, and country-level performance to inform **data-driven public health interventions**.

## Business Objective

To assess HIV cascade performance across SADC countries and provide insights for:

* **National AIDS Councils & Ministries of Health**
* **Civil Society Organisations**
* **Donor-funded HIV programmes**

The analysis aims to identify countries requiring targeted support, track progress over time, and guide **strategic resource allocation**.

## Key Questions Addressed

* Which countries are achieving the 95–95–95 targets?
* Where are the largest gaps in ART coverage and viral load suppression?
* How did COVID-19 impact HIV service delivery between 2020–2021?
* What year-on-year trends indicate programmatic success or concern?

## Tools & Methods

| Tool                      | Purpose                                                |
| ------------------------- | ------------------------------------------------------ |
| **MySQL Workbench**       | Data extraction, aggregation, and SQL-based analysis   |
| **VS Code**               | Documentation and project management                   |
| **Excel / Google Sheets** | Data validation, visualization, and dashboard creation |
| **CSV**                   | Data exchange and reproducibility                      |

**Analytical Approach:**

* Population estimation and indicator structuring
* HIV treatment cascade construction (95–95–95)
* Gap analysis across diagnosis, ART, and viral suppression
* Year-on-year trend interpretation
* Country-level comparison and dashboard-oriented storytelling
* Consideration of **COVID-19 disruptions** in 2020–2021

## Data Source

* **Synthetic, country-level dataset (2010–2023)**
* Designed to simulate realistic HIV cascade trends in the SADC region
* Inspired by UNAIDS 95–95–95 frameworks and WHO HIV monitoring indicators
* Enables **portfolio-friendly, privacy-safe analysis** without using individual-level data

## Key Deliverables

* **Cleaned dataset** for analytical use
* **SQL-derived outputs** showing ART coverage, viral suppression, and gaps
* **Insights and observations** by country and region
* **Visual dashboards**:

  * YoY ART coverage (2010–2023)
  * YoY viral load suppression (2010–2023)
  * ART–VL gap heatmap (2023)
  * Treatment cascade by country
  * COVID-19 impact visualization (2020–2021)
* **Executive Summary** highlighting strategic implications

## Repository Structure

```
01_Dataset/         - Source dataset and data dictionary
02_SQL/             - SQL queries and schema documentation
03_Analysis/        - SQL outputs and insights
04_Visualizations/  - Charts and dashboard visuals
05_Documentation/   - Methodology and supporting documentation
Executive_Summary.md- Key findings and strategic insights
Root README.md       - Project overview and repository guide
```

## Key Insights

* **Top ART coverage countries (2023):** Zimbabwe, Eswatini, Zambia, Tanzania
* **Countries with largest ART–VL gaps:** South Africa, Namibia, Mozambique
* **COVID-19 impact:** Temporary disruptions in 2020–2021 explain YoY volatility
* Year-on-year trend analysis helps **prioritize interventions and resources**

## Why This Project Matters

* Demonstrates **SQL-driven, reproducible analytics** for real-world public health challenges
* Bridges the gap between **data analysis and policy insight**
* Supports **evidence-based decision-making** for stakeholders in HIV programmes
* Serves as a **professional portfolio piece** showcasing analytical rigor and health data expertise

## Next Steps / Extensions

* Extend analysis to **sub-national (district-level) HIV trends**
* Integrate **interactive dashboards** for stakeholder engagement
* Expand framework to include **other health indicators** for multi-program monitoring