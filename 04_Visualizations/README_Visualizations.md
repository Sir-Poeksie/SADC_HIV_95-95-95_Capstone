# Visualizations Documentation

## SADC HIV 95–95–95 Analysis (2010–2023)

This document describes all analytical visualizations generated for the **SADC HIV 95–95–95 Analysis** project. Each visualization is mapped to its **chart type, data source, analytical purpose, and interpretation**, ensuring transparency, reproducibility, and clarity for technical and non-technical stakeholders.

All charts were created using **Google Sheets / Excel**, exported as PNG files, and are derived directly from SQL query outputs.

## Visualization Objectives

The visualizations aim to:

* Illustrate **long-term trends** in ART coverage and viral load suppression
* Compare **country-level performance** across the SADC region
* Identify **treatment cascade drop-offs**
* Quantify **gaps toward UNAIDS 95–95–95 targets**
* Contextualize anomalies caused by **COVID-19 disruptions (2020–2021)**

## Visualization Index & Specifications

### 1. YoY ART Coverage (2010–2023)

**File:** `YoY_ART_Coverage.png`

**Chart Type:**
Multi-line Line Chart

**Data Source:**
`03_Analysis/SQL_Outputs/ART_coverage_by_year.csv`

**Axes:**

* X-axis: Year (2010–2023)
* Y-axis: ART Coverage (%)
* Series: Selected SADC countries

**Purpose:**
To visualize year-on-year trends in ART coverage and assess progress toward the **second 95 target**.

**Analytical Value:**

* Identifies sustained growth, stagnation, or regression in ART access
* Enables cross-country comparison of ART scale-up trajectories
* Highlights volatility and recovery patterns over time

**Special Annotation:**
Years **2020–2021** are highlighted to reflect COVID-19-related service disruptions.

### 2. YoY Viral Load Suppression (2010–2023)

**File:** `VL_Suppression_YoY.png`

**Chart Type:**
Multi-line Line Chart

**Data Source:**
`03_Analysis/SQL_Outputs/VLsuppresion_by_year.csv`

**Axes:**

* X-axis: Year (2010–2023)
* Y-axis: Viral Load Suppression (%)
* Series: Selected SADC countries

**Purpose:**
To assess long-term viral load suppression performance, reflecting **treatment effectiveness and adherence quality**.

**Analytical Value:**

* Shows how ART coverage translates into clinical outcomes
* Highlights countries with strong VL monitoring systems
* Identifies temporary declines during the COVID-19 period

**Interpretation Note:**
High viral suppression despite moderate ART coverage may indicate strong adherence programs or effective clinical monitoring.

### 3. ART–Viral Load Gap (2023)

**File:** `ART_VL_Gap_Heatmap.png`

**Chart Type:**
Bar Chart with Conditional Color Gradient (Heatmap-style)

**Data Source:**
`03_Analysis/SQL_Outputs/SADC_leaderboard.csv`

**Axes:**

* X-axis: Country
* Y-axis: ART–VL Gap (%)
  *(ART Coverage − Viral Load Suppression)*

**Purpose:**
To identify misalignment between ART access and viral suppression outcomes in the latest year (2023).

**Analytical Value:**

* Highlights adherence, retention, or monitoring challenges
* Identifies countries requiring targeted programmatic intervention

**Color Encoding:**

* Green: Small or near-zero gap (high program efficiency)
* Yellow: Moderate gap
* Red: Large negative gap (priority for intervention)

### 4. Treatment Cascade by Country

**Files:**

* `Treatment_Cascade_by_Country_and_Year-1.png`
* `Treatment_Cascade_by_Country_and_Year-2.png`

**Chart Type:**
Stacked Bar Chart

**Data Source:**
`03_Analysis/SQL_Outputs/country_cascade_table.csv`

**Axes:**

* X-axis: Country
* Y-axis: Population count or percentage
* Stacks:

  * Diagnosed
  * On ART
  * Virally Suppressed

**Purpose:**
To visualize patient drop-offs across the HIV treatment cascade.

**Analytical Value:**

* Identifies where losses occur between diagnosis, treatment initiation, and suppression
* Supports targeted intervention planning at specific cascade stages

**Interpretation:**

* Narrow drop-offs indicate strong program performance
* Wide drop-offs signal systemic or operational challenges

### 5. Latest-Year Country Leaderboard (2023)

**File:** `Latest-Year_Country_Leaderboard.png`

**Chart Type:**
Sorted Bar Chart

**Data Source:**
`03_Analysis/SQL_Outputs/SADC_leaderboard.csv`

**Axes:**

* X-axis: Country
* Y-axis: Viral Load Suppression (%)

**Purpose:**
To rank SADC countries by viral load suppression performance in 2023.

**Analytical Value:**

* Quickly identifies top and bottom performers
* Useful for executive briefings and policy prioritization

### 6. Year-on-Year ART Coverage Change

**Files:**

* `YoY_ART_Coverage_Trends-2.png`
* `Pivoted_YoY_ART_Trends_Single-Row-by-Country.png`

**Chart Type:**
Line Chart / Pivot Table Visualization

**Data Source:**
`03_Analysis/SQL_Outputs/YoY_trends.csv`

**Purpose:**
To analyze volatility and recovery patterns in ART coverage.

**Analytical Value:**

* Detects sudden program shocks
* Highlights post-COVID recovery trajectories
* Differentiates stable vs unstable ART programs

### 7. 95–95–95 Target Gap Analysis

**Files:**

* `95-95-95_Target_Gap_Analysis-1.png`
* `95-95-95_Target_Gap_Analysis-2.png`

**Chart Type:**
Comparative Bar Chart / Benchmark Visualization

**Data Source:**
Derived from SQL outputs calculating diagnosed, ART, and viral suppression rates.

**Purpose:**
To compare country performance against UNAIDS 95–95–95 targets.

**Analytical Value:**

* Quantifies distance to global benchmarks
* Supports advocacy and strategic planning narratives

## SQL Output Evidence Screenshots

**Examples:**

* `Base_Table_Validation.png`
* `SHOW DATABASES in MySQL CLI.png`
* `Row-Count_Country-Coverage.png`

**Type:**
SQL Execution Evidence (CLI Screenshots)

**Purpose:**

* Demonstrates query execution and data validation
* Provides reproducibility and audit trail
* Not intended as analytical visualization

**Storage Location:**
`04_Visualizations/screenshots/`

## Summary

| Visualization Category   | Count    |
| ------------------------ | -------- |
| Trend Analysis Charts    | 4        |
| Gap & Benchmark Charts   | 3        |
| Cascade Analysis Charts  | 2        |
| Ranking Charts           | 1        |
| SQL Evidence Screenshots | Multiple |

## Final Note

These visualizations are designed to support **data-driven decision-making** for public health stakeholders, civil society organizations, and policymakers. All visuals align directly with SQL-derived outputs and are contextualized to account for external shocks such as **COVID-19**, ensuring responsible interpretation of trends and gaps.
