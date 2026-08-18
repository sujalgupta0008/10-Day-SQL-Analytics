# 📊 10-Day SQL Analytics Series

A practical SQL analytics project where I use **SQL Server** to solve real-world business questions using a single synthetic e-commerce dataset.

Instead of learning SQL syntax in isolation, this project focuses on applying SQL to:

- Analyze transactions
- Measure revenue
- Evaluate product performance
- Understand customer behavior
- Identify business trends
- Generate actionable insights

> **Business Question → SQL Analysis → Result → Business Insight**

---

## 🎯 Project Objective

The objective of this project is to analyze an e-commerce business progressively over 10 days, starting with fundamental SQL concepts and moving toward more advanced analytical techniques.

The same dataset is used throughout the series so that each analysis builds on the previous one.

By the end of the series, the project will cover:

- Order analysis
- Product performance
- Category performance
- Revenue analysis
- Customer analytics
- Customer segmentation
- CTEs
- Window functions
- Time-series analysis
- End-to-end business analysis

---

## 🗄️ Dataset

This project uses a **synthetic e-commerce dataset** created specifically for this SQL analytics series.

### Dataset Size

| Entity | Records |
|---|---:|
| Customers | 1,000 |
| Orders | 5,000 |
| Products | 80 |
| Categories | 8 |
| Order Items | ~12,500 |

### Database Tables

```text
customers
categories
products
orders
order_items
```

### Database Relationships

```text
customers
    │
    │ customer_id
    ▼
orders
    │
    │ order_id
    ▼
order_items
    │
    │ product_id
    ▼
products
    │
    │ category_id
    ▼
categories
```

---

## 🛠️ Tools & Technologies

- SQL Server
- T-SQL
- GitHub
- Relational Database Concepts
- Data Analytics

---

## 📅 10-Day SQL Analytics Roadmap

| Day | Business Question | Main SQL Concepts | Status |
|---|---|---|---|
| Day 1 | Which are the 10 highest-value orders? | SELECT, JOIN, WHERE, SUM, GROUP BY, ORDER BY, TOP | ✅ |
| Day 2 | Which products generate the most revenue? | JOIN, SUM, GROUP BY, ORDER BY, TOP | ✅ |
| Day 3 | Which product categories drive the most revenue? | Multi-table JOINs, Aggregation | ✅ |
| Day 4 | Which categories cross a specific revenue target? | HAVING | ⏳ |
| Day 5 | Who are the highest-value customers? | JOINs, Aggregation | ⏳ |
| Day 6 | How can customers be segmented by spending? | CASE WHEN | ⏳ |
| Day 7 | Which customers have high spending and repeat orders? | CTEs | ⏳ |
| Day 8 | Which products rank highest within each category? | Window Functions, RANK | ⏳ |
| Day 9 | How does revenue change month by month? | Date Functions | ⏳ |
| Day 10 | What are the key business insights? | End-to-End SQL Analysis | ⏳ |

**Status Legend:** ✅ Completed &nbsp;|&nbsp; ⏳ Upcoming

---

## 🔎 Day 1 — High-Value Orders

### Business Question

Which are the 10 highest-value orders in our e-commerce business, and who placed them?

### Tables Used
- orders
- customers
- order_items

### Analysis

Order value is calculated as:
Cancelled orders are excluded from the analysis.

### SQL Concepts
- SELECT, TOP, JOIN, WHERE, SUM, GROUP BY, ORDER BY

### SQL Query

```sql
SELECT TOP 10
    o.order_id,
    o.order_date,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS order_value
FROM dbo.orders o
JOIN dbo.customers c
    ON o.customer_id = c.customer_id
JOIN dbo.order_items oi
    ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled'
GROUP BY
    o.order_id,
    o.order_date,
    c.customer_name
ORDER BY order_value DESC;
```

### Key Takeaway

Multiple relational tables can be combined to transform transaction-level data into a business metric such as order value.

---

## 🔎 Day 2 — Top Revenue-Generating Products

### Business Question

Which 10 products generate the most revenue?

### Tables Used
- products
- order_items
- orders

### Metrics
- Units Sold
- Revenue

### SQL Concepts
- JOIN, SUM, GROUP BY, ORDER BY, TOP

### SQL Query

```sql
SELECT TOP 10
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM dbo.order_items oi
JOIN dbo.products p
    ON oi.product_id = p.product_id
JOIN dbo.orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY
    p.product_id,
    p.product_name
ORDER BY revenue DESC;
```

### Key Takeaway

Sales volume and revenue are different metrics. A product selling more units does not necessarily generate the most revenue.

---

## 🔎 Day 3 — Category Revenue Analysis

### Business Question

Which product categories are driving the most revenue?

### Tables Used
- order_items
- products
- categories
- orders

### Metrics
- Revenue
- Units Sold

### SQL Concepts
- Multi-table JOINs, SUM, GROUP BY, ORDER BY

### SQL Query

```sql
SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    SUM(oi.quantity) AS units_sold
FROM dbo.order_items oi
JOIN dbo.products p
    ON oi.product_id = p.product_id
JOIN dbo.categories c
    ON p.category_id = c.category_id
JOIN dbo.orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY
    c.category_id,
    c.category_name
ORDER BY revenue DESC;
```

### Key Takeaway

Category-level analysis helps move from individual product performance to a broader view of where the business generates revenue.

---

## 🔎 Day 4 — Revenue Threshold Analysis

### Business Question

Which product categories generate more than a specific revenue target?

### Planned Concepts
- GROUP BY, HAVING, Aggregation

This analysis will identify categories that cross a defined revenue threshold.

---

## 🔎 Day 5 — Customer Analysis

### Business Question

Who are the highest-value customers in the business?

### Planned Concepts
- JOIN, COUNT, SUM, GROUP BY, ORDER BY

---

## 🔎 Day 6 — Customer Segmentation

### Business Question

How can customers be segmented based on their spending?

### Planned Concepts
- CASE WHEN, Aggregation, Customer-level metrics

Example segments: High Value | Medium Value | Low Value

---

## 🔎 Day 7 — Repeat Customer Analysis

### Business Question

Which customers have both high spending and multiple orders?

### Planned Concepts
- Common Table Expressions (CTEs), Aggregation, Filtering

---

## 🔎 Day 8 — Product Ranking

### Business Question

Which products rank highest within each category?

### Planned Concepts
- Window Functions, RANK(), PARTITION BY, ORDER BY

---

## 🔎 Day 9 — Monthly Revenue Analysis

### Business Question

How does revenue change month by month?

### Planned Concepts
- Date functions, Aggregation, Time-series analysis

---

## 🔎 Day 10 — Final Business Analysis

### Business Question

What can we learn about the e-commerce business from our SQL analysis?

The final analysis will combine findings from the previous nine days across revenue, products, categories, customer behavior, sales trends, and business opportunities.

---

## 📂 Project Structure

```text
10-Day-SQL-Analytics/
│
├── README.md
│
├── dataset/
│   └── ecommerce_analytics.db
│
├── sql/
│   ├── day-01-high-value-orders.sql
│   ├── day-02-top-products.sql
│   ├── day-03-category-revenue.sql
│   ├── day-04-revenue-threshold.sql
│   ├── day-05-customer-analysis.sql
│   ├── day-06-customer-segmentation.sql
│   ├── day-07-cte-analysis.sql
│   ├── day-08-window-functions.sql
│   ├── day-09-monthly-revenue.sql
│   └── day-10-final-analysis.sql
│
└── screenshots/
    ├── day-01-result.png
    ├── day-02-result.png
    └── day-03-result.png
```

---

## 📈 Analytical Workflow

Every analysis in this project follows a structured workflow:


---

## 💡 What This Project Demonstrates

**SQL:** SELECT, WHERE, TOP, JOINs, Aggregations, GROUP BY, HAVING, ORDER BY, CASE WHEN, CTEs, Window Functions, Date Functions

**Analytics:** Revenue analysis, Product analysis, Category analysis, Customer analysis, Customer segmentation, Sales trends, Ranking, Business insight generation

**Business Thinking:** Every query starts with a business question and ends with an interpretable result.

---

## 📌 Dataset Disclaimer

The dataset used in this project is synthetic and was created for educational, portfolio, and SQL practice purposes. It does not contain real customer information or proprietary company data.

---

## 🚀 Project Progress

This repository is being updated throughout the 10-day SQL Analytics Series.

**10 Days. 1 Dataset. Real Business Questions. Practical SQL.**

---

## 👤 Author

**Sujal Gupta**

Data Analytics | SQL | Python | Power BI | Data Visualization

This project is part of my practical Data Analytics portfolio and learning journey.