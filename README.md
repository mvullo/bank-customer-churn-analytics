markdown
# Bank Customer Churn & Capital at Risk Analytics (SQL Server & Power BI)

![Dashboard Preview](dashboard_preview.png)

## 📌 Project Overview
End-to-end financial and behavioral data analysis evaluating customer attrition (**Churn Rate**) and deposit capital at risk across 10,000 retail banking clients in Germany, France, and Spain.

## 🛠️ Tech Stack & Architecture
* **SQL Server (T-SQL):** Exploratory data analysis, cohort segmentation (`CASE WHEN` for chronological age brackets and deposit tiers), and creation of an analytical database view (`vw_bank_churn_analytics`).
* **Power BI & DAX:** Dynamic KPI measures (`CALCULATE`, `DIVIDE`, `COUNTROWS`) tracking both customer attrition volume and lost deposit capital (`Balance`).

## 💡 Key Analytical Findings
1. **Disproportionate Capital Loss:** While overall customer churn stands at **20.37%** (2,037 clients), those departing account for **24.26%** of total bank deposits (**$185.6M**), indicating higher attrition among high-balance customers.
2. **Geographic & Activity Risk (Germany):** Germany exhibits nearly double the churn rate of France and Spain—peaking at **41.08%** among inactive German accounts—while holding almost twice the average account balance (~$119.7k).
3. **Product Concentration Anomaly:** Retention is optimal at **2 products** (**7.58%** churn), whereas clients holding **3 or 4 products** experience severe attrition (**82.71%** and **100%**, respectively), signaling cross-selling friction or fee overload.
