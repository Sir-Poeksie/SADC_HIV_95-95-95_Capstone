# Insights – ART Coverage & Viral Load Suppression (SADC Countries)

## 1. Overview

This analysis examines **ART (Antiretroviral Therapy) coverage, viral load (VL) suppression, and ART–VL gaps** across SADC countries from **2010–2023**, with emphasis on **2023 trends**.

**Objectives:**

* Identify **year-on-year (YoY) trends** in ART coverage and VL suppression.
* Highlight **top and bottom performers** by country.
* Quantify **ART–VL gaps** and efficiency.
* Provide actionable insights for **visual dashboards, policy decisions, and program optimization**.

**Data Sources:**

* `ART_Coverage_by_year.csv`
* `VLsuppression_by_year.csv`
* `YoY_trends.csv`
* `SADC_leaderboard.csv`
* `Bottom_4_VL-2023.csv` / `Top_4_VL_2023.csv`
* `country_Cascade_table.csv`

## 2. Key Trends

### 2.1 ART Coverage (2023)

**Top Performers:**

| Country           | ART Coverage (%) |
| ----------------- | ---------------- |
| Zimbabwe          | 86.72            |
| Eswatini          | 85.01            |
| Zambia & Tanzania | 84.61            |

**Bottom Performers:**

| Country      | ART Coverage (%) |
| ------------ | ---------------- |
| Namibia      | 69.04            |
| Mozambique   | 71.87            |
| South Africa | 72.27            |

**Year-on-Year Insights:**

* **Strong growth:** Zimbabwe, Eswatini, and Zambia recovered ART coverage post-pandemic.
* **Moderate growth:** South Africa and Namibia remain below 75%, suggesting **programmatic or systemic challenges**.
* **Volatility:** Botswana, Malawi, and Zimbabwe experienced YoY swings >15%.

### 2.2 Viral Load Suppression (2023)

**Top Performers:**

| Country      | VL Suppression (%) |
| ------------ | ------------------ |
| Zambia       | 94.48              |
| South Africa | 93.35              |
| Angola       | 89.12              |
| Eswatini     | 89.01              |

**Bottom Performers:**

| Country    | VL Suppression (%) |
| ---------- | ------------------ |
| Lesotho    | 81.67              |
| DRC        | 84.67              |
| Namibia    | 86.51              |
| Mozambique | 86.70              |

**Insights:**

* High ART coverage does **not always equate** to high VL suppression (e.g., Zimbabwe: ART 86.72% vs VL 87.12%).
* Countries with **small ART–VL gaps** (e.g., Zimbabwe, Tanzania) indicate **efficient programs and adherence**.

### 2.3 ART–Viral Load Gap (2023)

**Definition:**
ART–VL Gap = ART coverage (%) – VL suppression (%)

**Top Performers (smallest gap):**

* Zimbabwe: -0.41
* Lesotho: 0.54
* Tanzania: -3.47

**Bottom Performers (largest negative gap):**

* South Africa: -21.09
* Namibia: -17.47
* Mozambique: -14.83

**Insight:**
Large negative gaps highlight **retention, adherence, or reporting challenges**, while small gaps reflect **strong ART program efficiency**.

### 2.4 Cascade Analysis Highlights

Based on `country_Cascade_table.csv`:

* **Diagnosed vs PLHIV:** >80% diagnosed in most countries; exceptions include DRC and Mozambique.
* **On ART vs Diagnosed:** Drop-offs observed in Botswana and Mozambique.
* **VL Suppression vs On ART:** Notable drop-offs in South Africa, Mozambique, and Eswatini, reflecting ART–VL gaps.

### 2.5 COVID-19 Impact (2020 – Late 2021)

**ART Coverage:**

* Disruptions due to lockdowns, clinic closures, and travel restrictions.
* South Africa, Mozambique, and Namibia: YoY ART declines of 3–7%.

**Viral Load Testing & Suppression:**

* VL testing reduced as labs prioritized COVID-19 diagnostics.
* Temporary suppression drops observed in Eswatini, Zambia, and Zimbabwe, though retention largely held.

**Program Gaps Exacerbated:**

* ART–VL gaps widened temporarily; fewer VL tests **masked true suppression**.
* Countries with fragile ART systems (Mozambique, DRC) experienced setbacks in adherence and monitoring.

**Recovery (Late 2021–2023):**

* ART coverage rebounded across most countries.
* VL suppression programs resumed; countries with robust monitoring systems (Zimbabwe, Zambia) recovered fastest.

**Insight:**
COVID-19 disruptions explain **anomalies in 2020–2021 trends**. Analyses should treat these years as **pandemic-affected baselines**, not solely programmatic failures.

## 3. Country Performance Insights (2023)

| Country      | ART (%) | VL (%) | ART–VL Gap | Key Insight                                                           |
| ------------ | ------- | ------ | ---------- | --------------------------------------------------------------------- |
| Zimbabwe     | 86.72   | 87.12  | -0.41      | Efficient ART → VL translation; strong program performance            |
| Eswatini     | 85.01   | 89.01  | -3.99      | High VL suppression; minor gap indicates strong adherence             |
| Zambia       | 84.61   | 94.48  | -9.87      | VL suppression exceeds ART coverage; strong monitoring/data anomaly   |
| South Africa | 72.27   | 93.35  | -21.09     | Large gap; retention/adherence challenges and data issues             |
| Mozambique   | 71.87   | 86.70  | -14.83     | ART scale-up needed to align with VL outcomes                         |
| Namibia      | 69.04   | 86.51  | -17.47     | Significant gap; focus on adherence, retention, and program expansion |

## 4. Regional & Cluster Observations

* **Top 4 VL suppression (2023):** Zambia, South Africa, Angola, Eswatini
* **Bottom 4 VL suppression (2023):** Lesotho, DRC, Namibia, Mozambique
* Countries with **small ART–VL gaps** demonstrate well-functioning ART programs; **large gaps** indicate need for targeted interventions.

## 5. Year-on-Year Patterns

* **Volatile ART coverage:** Botswana, Eswatini, Malawi, Zimbabwe (>15% YoY swings).
* **Consistent VL improvement:** Zambia, South Africa, Angola.
* **Program efficiency:** Countries with high ART coverage + VL suppression serve as **regional benchmarks**.

## 6. Next Steps: Visualizations & Dashboards

**1. ART Coverage Trends (2010–2023):** Line graphs per country.
**2. Viral Load Suppression Trends (2010–2023):** Highlight top/bottom performers.
**3. ART–VL Gap Heatmap (2023):** Color-coded gap visualization.
**4. Cascade Analysis Dashboard:** PLHIV → Diagnosed → On ART → VL Suppressed, identifying drop-offs for interventions.

## 7. Executive Summary

* **High efficiency countries:** Zimbabwe, Tanzania, Eswatini data indicates strong ART adherence & VL suppression.
* **Programmatic gaps:** South Africa, Namibia, Mozambique data indicates targeted interventions required for adherence, retention, and monitoring.
* **COVID-19 context:** Temporary disruptions in 2020–2021 explain YoY volatility and should inform policy baselines.
* **Strategic implication:** Insights guide **policy prioritization, resource allocation, and program optimization** for SADC ART programs.
