# Case Study: B2B Contract Compliance & Revenue Leakage Audit

## Project Overview
Developed an end-to-end analytics solution to identify revenue risks and strategic expansion opportunities across corporate client accounts. By extracting and engineering raw relational data via SQL and translating it into an interactive Tableau dashboard, this project isolates active contract violations and uncovers high-performing tiers for targeted sales upsells.

---

## The STAR Breakdown

### 1. Situation 
The company managed complex B2B corporate contracts with tiered pricing structures tied to minimum annual volume commitments. Because transaction data was siloed across multiple relational database tables (`sales_orders`, `order_details`, `contract_terms`), management lacked visibility into which accounts were failing to meet volume agreements, resulting in unmonitored financial leakage and missed upsell indicators.

### 2. Task 
My objective was to build a dual-purpose data pipeline and visual dashboard that would:
* **Isolate Revenue Leakage:** Detect accounts falling significantly short of their minimum volume agreements while benefiting from heavily discounted contracted unit prices.
* **Surface Growth Opportunities:** Identify high-velocity accounts pacing well ahead of target thresholds to prioritize for sales contract expansion.

### 3. Action 
* **Database Querying & Joining:** Formulated complex, multi-table `JOIN` statements in SQLite to map account contract terms directly to granular order fulfillment data.
* **Data Aggregation & Condition Filtering:** Implemented advanced conditional logic utilizing `SUM()` window functions, `GROUP BY` clauses, and strict `HAVING` filters to calculate variance between agreed minimums and actual quantities shipped.
* **Financial Impact Modeling:** Built custom calculated fields directly into the SQL layer to mathematically isolate a high-urgency revenue loss threshold (flagging accounts with > 40% volume deficits and > $25,000 in trailing losses).
* **Dashboard Architecture:** Exported structured datasets into Tableau Public to design a synchronized business application. Built a high-contrast horizontal bar chart to act as an executive compliance alert, balanced against an multi-variate scatter plot breaking out fulfillment performance by unique product categories.

### 4. Result 
* **Instant Risk Detection:** Successfully isolated a high-priority contract violation for a key account (**Zenith Holdings | Footwear**), explicitly identifying **$30,265.12 in uncaptured revenue leakage** stemming from a 424 vs. 2,479 unit fulfillment deficit.
* **Strategic Upsell Pipeline:** Segmented the remaining client portfolio into an interactive scatter plot, giving account managers immediate visual clarity on which product categories (e.g., Apparel vs. Equipment) are pacing toward early volume completion.
* **Executive Scannability:** Delivered a clean, professional dashboard designed for rapid decision-making, cutting down audit assessment cycles from weeks of cross-referencing tables to a single glance.

---

## Technical Stack Used
* **Data Engineering:** SQLite (Multi-table Joins, Aggregations, Window Functions, HAVING Filters)
* **Data Visualization:** Tableau Public (Calculated fields, Scatter Plots, Bar Chart Alerts, Dashboard Layout Design)
* **Methodology:** STAR Performance Frame, Financial Auditing Logic

---

🔗 **Live Interactive Dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/brandon.stone8552/viz/B2BContractComplianceRevenueLeakagePortfolioAudit/B2BContractComplianceRevenueLeakagePortfolioAudit)
