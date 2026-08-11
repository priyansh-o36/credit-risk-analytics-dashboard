# Credit Risk & Customer Portfolio Analytics Dashboard

## 📌 Executive Summary
This project analyzes customer demographic, financial, and transactional data across 10,000+ credit card accounts to evaluate portfolio health, segment customers by value, and identify key drivers of credit risk and user churn. The end-to-end pipeline extracts insights via MySQL queries and surfaces interactive visualizations through Power BI.

---

## 🛠️ Tech Stack & Skills
* **Database & Querying:** MySQL (CTEs, Window Functions `NTILE`, Conditional Aggregations `CASE WHEN`, `GROUP BY`)
* **Business Intelligence:** Power BI (Interactive Slicers, Matrix Visuals, Dynamic Cross-filtering)
* **Analytical Techniques:** RFM (Recency, Frequency, Monetary) Segmentation, Risk Cohort Analysis, Churn Demographics Analysis

---

## 🔍 Analytical Pipeline & Key SQL Insights

### 1. Customer RFM Segmentation
Segmented users into value quartiles based on transaction frequency and total spend volume using `NTILE(4)` window functions to isolate VIP tiers from casual users.

### 2. Credit Utilization & Risk Cohorts
Categorized accounts by revolving credit utilization bands (`<30%` Low Risk, `30–74%` Medium Risk, `>=75%` High Risk) to track balance distribution across income categories.

### 3. Demographic Churn Analysis
Evaluated churn rates across age groups and genders to pinpoint high-attrition segments driving the overall portfolio churn rate (~16%).

---

## 📊 Dashboard Preview
![Dashboard Preview](screenshots/dashboard_preview.png)

---

## 💡 Key Business Recommendations
* **Proactive Credit Limit Adjustments:** Implement lower automated limits or early risk alerts for accounts exceeding 75% credit utilization.
* **Targeted Retention Strategies:** Design specialized retention and engagement programs for high-churn age cohorts identified in demographic heatmaps.