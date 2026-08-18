# 📊 Customer Churn Analysis

> **A business-focused customer churn and revenue-risk analysis built with Power BI, SQL, and data visualization.**

![Power BI](https://img.shields.io/badge/Power%20BI-Data%20Analytics-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-Analysis-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Data Analysis](https://img.shields.io/badge/Data%20Analysis-Customer%20Churn-6C63FF?style=for-the-badge)
![Status](https://img.shields.io/badge/Project-Completed-2EA44F?style=for-the-badge)

---

## 📌 Project Overview

Customer churn is a major business challenge because losing customers can directly impact recurring revenue and long-term customer value.

This project analyzes customer churn patterns and revenue risk using **Power BI**. The dashboard transforms customer-level data into interactive business insights, helping identify:

- Which customers are most likely to churn
- How churn changes with customer tenure
- Whether higher monthly charges are associated with higher churn
- Which customer characteristics and service choices are associated with churn
- Which churned customers represent higher revenue exposure

The final dashboard is designed as a **business-facing analytical report**, rather than only a collection of charts.

---

## 🎯 Business Objectives

The main objectives of this project are to:

1. Measure customer churn and identify high-risk segments.
2. Analyze churn across different customer tenure groups.
3. Compare churn across monthly charge segments.
4. Understand the relationship between contract type and churn.
5. Analyze churn by internet service and payment method.
6. Identify high-value churned customers.
7. Estimate revenue at risk from churned customers.
8. Present the findings through an interactive Power BI dashboard.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **Power BI** | Data modeling, DAX, interactive dashboard and visualization |
| **SQL** | Data exploration, filtering, aggregation and analytical queries |
| **Excel / CSV** | Source data and preliminary data handling |
| **DAX** | KPI and churn-related calculations |
| **Power BI Slicers** | Interactive filtering and customer segmentation |

---

## 📂 Dataset

The dataset contains customer-level information used to analyze churn behavior and revenue exposure.

### Key fields used in the analysis

- `customer_id`
- `gender`
- `dependents`
- `partner`
- `tenure`
- `monthly_charges`
- `total_charges`
- `contract`
- `internet_service`
- `payment_method`
- `churn`
- `device_protection`
- `online_backup`
- `online_security`
- `paperless_billing`
- `phone_service`
- Other customer/service attributes available in the dataset

### Important measures

The dashboard includes calculated measures such as:

- Average Tenure
- Total Revenue
- Average Monthly Charges
- Revenue at Risk
- Churn Rate
- Churned Customer Count

---

# 📊 Dashboard

The Power BI report is organized into multiple analytical pages.

## 1️⃣ Customer Churn Overview

This page provides a high-level view of the customer base and overall churn situation.

### Key analysis

- Total customers
- Churned customers
- Overall churn rate
- Revenue metrics
- Customer segmentation
- Churn distribution

**Purpose:**  
Give management a quick overview of the overall customer churn situation.

---

## 2️⃣ Churn Analysis

This page focuses on identifying patterns behind customer churn.

### Analysis includes

- Churn by Contract
- Churn by Internet Service
- Churn by Payment Method
- Customer segmentation
- Comparative churn analysis

### Business question

> **Which customer groups and service choices are associated with higher churn?**

---

## 3️⃣ Customer & Revenue Risk

This page focuses on the financial impact of customer churn.

### KPIs

| KPI | Value |
|---|---:|
| **Average Tenure** | 32.37 months |
| **Total Revenue** | 456.12K |
| **Average Monthly Charges** | 64.76 |
| **Revenue at Risk** | 139.13K |

### Visuals

- Churn Rate by Monthly Charge Segment
- Churn Rate by Customer Tenure
- Top 10 Churned Customers by Monthly Charges
- Contract slicer
- Internet Service slicer
- Payment Method slicer
- Gender slicer

### Business question

> **Which customers represent the highest potential revenue risk?**

---

# 🔎 Key Findings

Based on the current dashboard analysis:

### 1. Tenure is strongly associated with churn

The dashboard shows the highest churn rate among customers with shorter tenure.

| Tenure Segment | Churn Rate |
|---|---:|
| **0–12 Months** | **47.44%** |
| **13–24 Months** | **28.71%** |
| **25–48 Months** | **20.39%** |
| **49+ Months** | **9.51%** |

**Insight:** Newer customers appear to be the highest-risk group, while long-tenure customers show substantially lower churn.

---

### 2. Higher monthly charges show higher churn

| Monthly Charge Segment | Churn Rate |
|---|---:|
| **High Charges** | **33.99%** |
| **Medium Charges** | **29.50%** |
| **Low Charges** | **11.59%** |

**Insight:** Customers paying higher monthly charges show a noticeably higher churn rate than customers in the low-charge segment.

---

### 3. Revenue exposure from churn is significant

The dashboard currently shows:

> **Revenue at Risk: 139.13K**

This metric highlights the financial importance of retaining customers who have already been identified as churned/high-risk within the analysis logic.

---

### 4. High-value churned customers deserve attention

The **Top 10 Churned Customers by Monthly Charges** table highlights customers with relatively high monthly charges.

This helps the business move from:

**“How many customers churned?”**

to:

**“Which churned customers have the highest financial impact?”**

---

# 💡 Business Recommendations

Based on the dashboard findings, the following actions can be considered:

### 1. Strengthen early-stage customer retention

Customers in their first 12 months show the highest churn rate.

Possible actions:

- Improve onboarding
- Create 30/60/90-day engagement programs
- Offer early loyalty incentives
- Identify dissatisfied customers before renewal

### 2. Review high-charge customer experience

High-charge customers have a higher churn rate.

Possible actions:

- Investigate reasons for dissatisfaction
- Provide personalized retention offers
- Improve service quality for premium customers
- Monitor high-value customers proactively

### 3. Focus on high-value churn-risk customers

Use monthly charges and customer tenure together to prioritize retention efforts.

A customer with:

**High Monthly Charges + Low Tenure + High Churn Risk**

can be treated as a high-priority retention candidate.

### 4. Monitor contract behavior

Contract type should be monitored because customers on different contract structures can exhibit different retention patterns.

---

# 📈 Dashboard Design

The dashboard uses:

- KPI cards for important business metrics
- Bar/column charts for segment comparisons
- Tables for customer-level investigation
- Slicers for interactive filtering
- Consistent visual hierarchy
- Business-focused page titles
- Conditional formatting for customer-level analysis

The goal was to keep the report **simple, readable, interactive and decision-oriented**.

---

# 📁 Project Structure

```text
customer-churn-analysis-powerbi/
│
├── 📁 PowerBI/
│   └── Customer_Churn_Analysis.pbix
│
├── 📁 Dataset/
│   └── customer_churn_analysis.csv
│
├── 📁 SQL/
│   └── churn_analysis.sql
│
├── 📁 Screenshots/
│   ├── page1_overview.png
│   ├── page2_churn_analysis.png
│   └── page3_customer_revenue_risk.png
│
└── README.md
```

> **Note:** File names may differ slightly depending on the final project folder structure.

---

# 🖼️ Dashboard Preview

## Page 1 — Customer Churn Overview

<img width="1437" height="796" alt="Dashboard_Page 1" src="https://github.com/user-attachments/assets/adca35d4-29e3-4b93-99dc-c3e79f9a1de7" />


## Page 2 — Churn Analysis

<img width="1464" height="799" alt="Dashboard_Page 2" src="https://github.com/user-attachments/assets/2d8e65cc-51b3-43ba-b938-948868c9c063" />


## Page 3 — Customer & Revenue Risk

<img width="1455" height="796" alt="Dashboard_Page 3" src="https://github.com/user-attachments/assets/2cce5b7f-e261-42ca-b980-8249519d8843" />



---

# 🚀 How to Use the Project

### Option 1 — View the dashboard

1. Download the `.pbix` file from the repository.
2. Open it using **Power BI Desktop**.
3. Explore the dashboard pages.
4. Use the slicers to filter the analysis.

### Option 2 — Explore the SQL analysis

Open:

```text
SQL/customer_churn_analysis.sql
```

Review the queries used for customer-level analysis, aggregation and business questions.

### Option 3 — Explore the dataset

Open the dataset from:

```text
Dataset/customer_churn_analysis.csv
```

and inspect the customer-level fields used in the Power BI report.

---

# 🧮 Analytical Approach

The project follows a simple analytics workflow:

```text
Raw Customer Data
       ↓
Data Cleaning & Preparation
       ↓
Data Exploration
       ↓
SQL Analysis
       ↓
Power BI Data Model
       ↓
DAX Measures
       ↓
Interactive Visualizations
       ↓
Business Insights
       ↓
Recommendations
```

---

# 📌 Example Business Questions

The project can answer questions such as:

1. What is the overall customer churn rate?
2. Which tenure group has the highest churn?
3. How does churn vary by monthly charge?
4. Which contract type has higher churn?
5. How does internet service relate to churn?
6. Which payment methods are associated with higher churn?
7. Which customers have the highest monthly charges?
8. How much revenue is potentially at risk?
9. Which customer segments should be prioritized for retention?
10. Are newer customers more likely to churn than long-term customers?

---

# 🧠 Skills Demonstrated

This project demonstrates practical skills in:

### Data Analytics
- Exploratory Data Analysis
- Customer segmentation
- Churn analysis
- Revenue-risk analysis
- Business problem solving

### SQL
- SELECT
- WHERE
- GROUP BY
- HAVING
- Aggregate functions
- CASE statements
- JOINs
- Subqueries
- Window functions

### Power BI
- Data modeling
- DAX measures
- KPI cards
- Slicers
- Tables
- Bar/column charts
- Interactive filtering
- Dashboard design
- Business storytelling

---

# 📚 Project Outcome

This project converts raw customer data into an interactive business intelligence solution that helps identify:

**who is churning → where churn is concentrated → which customers are financially important → where retention efforts should be focused.**

---

# 👨‍💻 Author

## Md Kasif Zaffar

**Aspiring Data Analyst**

Skills:

`SQL` • `Power BI` • `Excel` • `Data Analysis`

- 💼 LinkedIn: [Md Kasif Zaffar](https://www.linkedin.com/in/md-kasif-zaffar-74121a261/)
- 💻 GitHub: [kasifzafar](https://github.com/kasifzafar)

---

## ⭐ If you find this project useful

Feel free to explore the repository and provide feedback.

**Thank you for visiting!**
