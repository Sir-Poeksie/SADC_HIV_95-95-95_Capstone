## Methodology

### SADC HIV 95–95–95 Analysis (2010–2023)

## 1. Analytical Approach

This project follows a **structured data analysis process** aligned with the **Google Data Analytics framework**:

1. **Ask** – Define the business and policy questions
2. **Prepare** – Structure and document the dataset
3. **Process** – Load, validate, and clean data using SQL
4. **Analyze** – Generate insights through SQL queries
5. **Share** – Create visualizations and summaries
6. **Act** – Provide actionable insights for stakeholders

The analysis focuses on **HIV treatment cascade performance** across SADC countries, with particular attention to ART coverage, viral load suppression, and gaps relative to UNAIDS 95–95–95 targets.

## 2. Data Preparation

### 2.1 Dataset Description

* **Source:** Synthetic dataset
* **Coverage:** SADC countries
* **Timeframe:** 2010–2023
* **Granularity:** Country-level, annual metrics
* **Format:** CSV

The dataset simulates realistic trends observed in UNAIDS and WHO HIV reporting frameworks while remaining safe for public sharing.

### 2.2 Data Dictionary

The dataset includes the following indicators:

* PLHIV
* Diagnosed (Know_Status)
* On ART
* Viral Load Tests Done
* Virally Suppressed
* ART Coverage (%)
* Viral Load Suppression Rate (%)

Full schema documentation is provided in `02_SQL/schema.md`.

## 3. Data Loading & Processing

### 3.1 Environment

* **Database:** MySQL
* **Client:** MySQL Workbench & MySQL CLI
* **Supporting Tools:** VS Code, Excel, Google Sheets

### 3.2 Table Creation

A relational table (`SADC_HIV_2010_2023`) was created using appropriate data types for numeric precision and analytical consistency.

### 3.3 Data Import

Data was loaded using:

* `LOAD DATA LOCAL INFILE`
* Explicit delimiter definition (`;`)
* Header row exclusion
* Validation through row counts and schema inspection

Screenshots of successful imports and validation steps are stored under `04_Visualizations/screenshots/`.

## 4. Data Validation & Quality Checks

The following checks were performed:

* Total row counts
* Country coverage verification
* Year range validation (2010–2023)
* NULL and division-by-zero protection using `NULLIF`
* Logical consistency across cascade indicators

These checks ensured the dataset was fit for analytical use.

## 5. Analytical Techniques

### 5.1 Descriptive Analysis

* Country-level ART coverage and viral suppression rates
* Year-on-year trends
* Latest-year (2023) performance summaries

### 5.2 Trend Analysis

* Window functions (`LAG`) to calculate year-on-year change
* Identification of volatility and recovery patterns

### 5.3 Gap Analysis

* Comparison against UNAIDS 95–95–95 targets
* Calculation of ART–VL gaps
* Identification of countries with misalignment between treatment access and outcomes

### 5.4 Cascade Analysis

* Visualization of drop-offs from diagnosis → ART → viral suppression
* Identification of programmatic bottlenecks

## 6. COVID-19 Contextualization

Special analytical consideration was given to **2020–2021**, recognizing:

* ART initiation disruptions
* Reduced viral load testing capacity
* Temporary declines or stagnation in performance metrics

These years are treated as **pandemic-affected baselines**, not purely programmatic failures.

## 7. Visualization & Reporting

* Charts were created using **Excel / Google Sheets**
* All visuals are directly derived from SQL outputs
* Visuals include trend lines, bar charts, cascade diagrams, and gap heatmaps
* Screenshots provide auditability and reproducibility

Visual documentation is stored in `04_Visualizations/`.

## 8. Limitations

* The dataset is **synthetic** and should not be interpreted as real surveillance data
* Country-level aggregation masks sub-national variation
* Some volatility reflects simulated reporting gaps

Despite these limitations, the dataset is appropriate for demonstrating analytical techniques, storytelling, and decision-support workflows.

## 9. Ethical Considerations

* No real patient data was used
* No personally identifiable information (PII) is included
* The project complies with ethical data-sharing and privacy standards

## 10. Conclusion

This methodology demonstrates a complete, reproducible data analysis workflow suitable for public health analytics, policy support, and entry-level data analyst roles. The approach emphasizes **clarity, transparency, and actionable insight generation**.
