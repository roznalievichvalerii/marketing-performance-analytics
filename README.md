# 📊 Marketing Performance Analytics (PostgreSQL & Tableau)

An end-to-end marketing analytics project consolidating multi-channel paid acquisition data (**Facebook Ads** and **Google Ads**) into a unified data mart and an interactive executive dashboard.

🔗 **[Explore the Live Interactive Dashboard on Tableau Public](https://public.tableau.com/views/MarketingPerformanceDashboard_17955512391250/MarketingPerformanceDashboard?:language=en-US&:display_count=n&:origin=viz_share_link
)**

![Marketing Performance Dashboard](dashboard_preview.png)

---

## 🎯 Business Objective
Marketing teams often struggle with fragmented reporting across different ad platforms. The goal of this project was to clean, normalize, and merge cross-platform campaign logs (**$29M+ Ad Spend**, **70.8M Impressions**, **12.2K+ Leads**) to evaluate channel efficiency, monitor KPI dynamics, and identify high-CPL anomalies.

---

## 🛠️ Tech Stack & Methodology

### 1. Data Engineering & Transformation (`PostgreSQL`)
* **Cross-Platform Consolidation:** Merged raw Facebook and Google Ads tables using `UNION ALL` and Common Table Expressions (`CTEs`).
* **URL & Text Decoding:** Built a custom PostgreSQL function to decode percent-encoded Cyrillic and special characters in campaign URLs.
* **Feature Extraction:** Parsed `utm_campaign` and ad parameters using Regular Expressions (`REGEX`).
* **Data Cleaning:** Normalized `NULL` values and standardized metric schemas for BI consumption.
* 📄 *Full SQL script available in [`marketing_ads_dataset.sql`](marketing_ads_dataset.sql).*

### 2. Data Visualization & BI (`Tableau Public`)
* **Executive KPI Overview:** 9 core marketing metrics (`Spend`, `Impressions`, `Clicks`, `Leads`, `CTR`, `CPC`, `CPL`, `CPM`, `ROMI`).
* **Dynamic Metric Switching:** Implemented a `Select Metric` parameter allowing stakeholders to toggle all charts dynamically across 6 performance and cost metrics.
* **Statistical & Trend Analysis:** Built a dual-axis `Spend vs Leads` chart with a **77.76% Pearson correlation** indicator (calculated via LOD expressions) alongside platform-level monthly trends.
* **Interactive Cross-Filtering:** Configured **Dashboard Filter Actions** enabling click-to-filter drill-downs from the `Campaign Efficiency Scatter Plot` directly into time-series trends.

---

## 💡 Key Analytical Insights
1. **Strong Spend-to-Lead Scalability:** Overall ad spend and lead volume show a strong positive correlation (**77.76%**), confirming predictable lead generation at scale across core campaigns.
2. **High-CPL Anomalies:** The **Brand** campaign exhibits a disproportionately high CPL (**$30,328**) compared to the portfolio average (**$2,335.35**), signaling a need for budget reallocation or targeting review.
3. **Late-2022 Cost Surge:** Both Facebook and Google Ads experienced a sharp CPL spike in late 2022, requiring deeper audience fatigue and bid-strategy audits.

---

## 📐 Key KPI Definitions
All metrics are calculated dynamically using aggregated ratios to prevent averaging errors across campaign levels:
* **CTR (Click-Through Rate):** `SUM(clicks) / SUM(impressions)`
* **CPC (Cost Per Click):** `SUM(spend) / SUM(clicks)`
* **CPL (Cost Per Lead):** `SUM(spend) / SUM(leads)`
* **CPM (Cost Per Mille):** `(SUM(spend) / SUM(impressions)) * 1000`
* **ROMI (Return on Marketing Investment):** `(SUM(value) - SUM(spend)) / SUM(spend)`

---

## 📂 Repository Structure
* `marketing_ads_dataset.sql` — PostgreSQL script for data consolidation, custom URL decoding (`plpgsql`), regex UTM extraction, and null handling.
* `dashboard_preview.png` — High-resolution preview of the final Tableau Public dashboard.
* `README.md` — Project documentation, methodology, and key analytical findings.
