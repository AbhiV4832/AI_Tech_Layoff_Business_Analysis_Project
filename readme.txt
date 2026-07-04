# 📊 AI & Tech Layoffs Intelligence Analysis (2020–2026)

An end-to-end Data Analytics project that analyzes global AI and technology layoffs from **2020 to 2026** using **Python, MySQL, SQL, and Power BI**. The project follows a complete analytics pipeline—from data cleaning and feature engineering to SQL-based business analysis and interactive dashboard development—to uncover trends in workforce reductions across the global tech industry.

---

## 📖 Project Overview

The rapid growth of AI and changing market conditions have significantly impacted employment across the technology sector. This project explores these changes by analyzing layoff events from companies worldwide and answering real business questions through data.

The workflow demonstrates the complete lifecycle of a Data Analyst project:

- Data Cleaning using Python
- Exploratory Data Analysis (EDA)
- Feature Engineering
- Database Integration using SQLAlchemy
- Business Analysis using MySQL
- Interactive Dashboard Development in Power BI
- Business Recommendations based on insights

---

## 🎯 Business Objectives

- Identify industries and companies with the highest layoffs.
- Analyze year-over-year and quarterly layoff trends.
- Compare AI-related and Non-AI layoffs.
- Measure the severity of workforce reductions.
- Identify companies with repeated layoff events.
- Analyze geographic distribution of layoffs.
- Build a custom **Layoff Dependency Index** to identify high-risk industries and companies.
- Present insights through an interactive Power BI dashboard.

---

# 📂 Dataset Information

| Attribute | Value |
|------------|--------|
| Dataset | Global AI & Tech Layoffs (2020–2026) |
| Layoff Events | 1,850 |
| Employees Laid Off | 8.2 Million+ |
| Industries | 49 |
| Countries | 40+ |
| Time Period | 2020–2026 |

The dataset contains information such as:

- Company
- Industry
- Headquarters
- Founded Year
- Company Size
- Number of Employees Laid Off
- Percentage of Workforce Laid Off
- Layoff Date
- Primary Layoff Reason
- Stock Price Change
- AI-related Layoff Flag

---

# 🛠 Tech Stack

- Python
- Pandas
- NumPy
- SQLAlchemy
- MySQL
- SQL
- Power BI
- Jupyter Notebook

---

# 📌 Project Workflow

```
Raw Dataset
      │
      ▼
Data Cleaning (Python)
      │
      ▼
Exploratory Data Analysis
      │
      ▼
Feature Engineering
      │
      ▼
Load Clean Data into MySQL
      │
      ▼
Business Analysis using SQL
      │
      ▼
Interactive Power BI Dashboard
      │
      ▼
Business Insights & Recommendations
```

---

# ⚙️ Data Cleaning

The dataset was cleaned using Python and Pandas.

Cleaning steps included:

- Handling missing values
- Removing inconsistencies
- Correcting data types
- Standardizing categorical values
- Preparing data for SQL analysis
- Exporting cleaned data into MySQL using SQLAlchemy

---

# 🧠 Feature Engineering

Several new analytical features were created to enable deeper business insights.

### Company Age

Calculated from the company's founding year.

### Company Size Category

Companies were grouped into:

- Micro
- Small
- Medium
- Large

### Layoff Severity

Layoff events were classified as:

- Low
- Moderate
- High
- Severe

based on the percentage of workforce reduced.

### Stock Price Change Intensity

Categorized stock market reaction following layoff announcements.

### Layoff Dependency Index (Custom Metric)

A custom metric designed to identify industries and companies that repeatedly rely on layoffs as a restructuring strategy.

---

# 💾 SQL Analysis

Business analysis was performed using MySQL with both basic and advanced SQL concepts.

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- Aggregate Functions
- Joins
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- ROW_NUMBER()
- Rolling Totals
- Self Joins

---

# 📈 Business Questions Answered

- Which industries experienced the highest layoffs?
- Which companies conducted layoffs multiple times?
- Which countries contributed the highest share of layoffs?
- How have layoffs changed year-over-year?
- Which companies reduced the highest percentage of their workforce?
- Which industries rely most on layoffs as a restructuring strategy?
- Which months and quarters consistently experience the highest layoffs?
- Which companies are considered high risk based on repeated layoffs?

---

# 📊 Power BI Dashboard

The project includes an interactive Power BI dashboard designed for business users.

## Executive Dashboard

- Overall KPIs
- Layoff Trend Analysis
- Industry-wise Layoffs
- AI vs Non-AI Layoffs
- Country-wise Layoffs
- Primary Reasons for Layoffs

## Company Intelligence Dashboard

- Company KPIs
- Top Companies by Total Layoffs
- Company Treemap
- Layoff Severity Distribution
- Workforce Reduction Analysis
- Searchable Company Table
- Interactive Filters

---

# 🔍 Key Insights

- More than **8.2 million** jobs were lost between 2020 and 2026.
- The **E-Commerce / Cloud** industry recorded the highest layoffs.
- The **United States** accounted for more than half of global layoffs.
- **2023** experienced the largest layoff wave during the observed period.
- **Quarter 1 (Jan–Mar)** consistently recorded the highest layoffs.
- AI-driven restructuring emerged as one of the leading causes of workforce reductions.
- Several companies exhibited repeated layoff behavior, indicating long-term organizational restructuring.

---

# 📁 Repository Structure

```
AI-Tech-Layoffs-Analysis
│
├── Data
│   ├── Raw Dataset
│   └── Cleaned Dataset
│
├── Python
│   └── Data Cleaning & EDA Notebook
│
├── SQL
│   └── Business Queries
│
├── Power BI
│   └── Interactive Dashboard
│
├── Project Report
│
└── README.md
```

---

# 🚀 Skills Demonstrated

### Python

- Data Cleaning
- Exploratory Data Analysis
- Feature Engineering
- Data Transformation
- Data Export using SQLAlchemy

### SQL

- Database Querying
- CTEs
- Window Functions
- Ranking Functions
- Rolling Aggregations
- Business Problem Solving

### Power BI

- Dashboard Design
- KPI Development
- DAX Measures
- Interactive Slicers
- Drill-through Analysis
- Data Storytelling

### Business Analytics

- Trend Analysis
- Risk Analysis
- Workforce Analytics
- Industry Benchmarking
- Strategic Business Insights

---

# 📈 Business Impact

This project demonstrates how data analytics can transform raw workforce data into meaningful business intelligence.

The insights generated can help:

- Business Leaders monitor workforce trends.
- HR Teams understand restructuring patterns.
- Investors identify high-risk industries and companies.
- Analysts evaluate AI-driven organizational changes.
- Decision-makers support strategic workforce planning.

---

# 📚 What I Learned

Through this project, I gained hands-on experience in building an end-to-end analytics solution by integrating Python, SQL, and Power BI into a single workflow. It strengthened my understanding of data cleaning, feature engineering, advanced SQL querying, dashboard development, and translating raw data into actionable business insights.

---

## ⭐ If you found this project useful or interesting, consider giving it a star!