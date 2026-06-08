# Telecom Customer Churn Analysis

End-to-end data analysis project exploring the drivers of customer churn in a telecom company — combining SQL, Python, and Power BI to answer 12 business research questions and deliver actionable retention recommendations.

---

## Business Question

> What are the key factors driving customer churn, and how can the company use data to identify and retain at-risk customers?

---

## Dataset

- **Source:** IBM Telco Customer Churn Dataset (Kaggle)
- **Size:** 7,043 customers · 33 features
- **Key variables:** Churn label, Contract type, Internet type, Monthly Charge, Tenure, Satisfaction Score, CLTV, Streaming services
- **Snapshot:** Q3 — single point in time

---

## Tools & Stack

| Layer | Technology |
|---|---|
| Data cleaning & EDA | Python · Pandas |
| Querying & aggregation | SQL Server |
| Visualization & reporting | Power BI |
| Presentation | PowerPoint (Gamma) |

---

## Analysis Structure

12 research questions across 4 themes:

**Churn Overview**
- Overall churn rate and distribution
- Churn rate by contract type (monthly / annual / two-year)

**Service Impact**
- Churn by internet type (Fiber Optic / Cable / DSL / None)
- Effect of streaming service usage on churn

**Financial Signals**
- Monthly charge comparison: churned vs. retained
- CLTV distribution across tenure buckets

**Satisfaction & Loyalty**
- Satisfaction score vs. churn risk
- Tenure as a churn predictor
- Services count and its relationship with retention

---

## Key Findings

| Finding | Detail |
|---|---|
| Overall churn rate | 26.5% of customers churned |
| Highest-risk contract | Month-to-month: **45.8%** churn rate |
| Lowest-risk contract | Two-year: **2.6%** churn rate |
| Highest-risk internet type | Fiber Optic: **41%** churn rate |
| Satisfaction gap | Churned customers avg **1.74** vs retained **3.79** |
| Tenure gap | Churned avg **18 months** vs retained **37.6 months** |

---

## Retention Recommendations

1. **Migrate high-risk customers** from monthly to annual/two-year contracts with targeted incentives
2. **Investigate Fiber Optic quality issues** — highest churn despite being a premium service
3. **Introduce streaming bundles** — streaming users show lower churn and higher engagement
4. **Prioritize early-tenure customers** — the first 18 months are the highest-risk window

---

## Project Structure

```
telecom-churn-analysis/
├── Python-Telcom.ipynb          # EDA and analysis notebook
├── Telcom-SQL.sql               # 12 SQL queries (one per research question)
├── Telco_Churn_clean_final.csv  # Main customer dataset
├── Status_Analysis_clean_final.csv  # Churn status + CLTV + satisfaction
└── README.md
```

---

## Setup

```bash
# Run the notebook
jupyter notebook Python-Telcom.ipynb

# Or run SQL queries directly against SQL Server
# Import the two CSV files as tables: Telco_Churn_clean_final, Status_Analysis_clean_final
```

---

*Orli Bitau · Business Administration & Information Systems · Kiryat Ono Academic College*
