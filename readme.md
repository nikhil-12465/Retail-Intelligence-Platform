# 🛍️ Retail Intelligence Platform

<div align="center">

### 🚀 End-to-End Retail Analytics Platform using Python, SQL, Google BigQuery & Power BI

[![Python](https://img.shields.io/badge/Python-3.11-blue?logo=python)](https://python.org)
[![Power BI](https://img.shields.io/badge/PowerBI-Dashboard-F2C811?logo=powerbi)](https://powerbi.microsoft.com/)
[![Google BigQuery](https://img.shields.io/badge/Google-BigQuery-4285F4?logo=googlecloud)](https://cloud.google.com/bigquery)
[![SQL](https://img.shields.io/badge/SQL-Analytics-orange)]()
[![Pandas](https://img.shields.io/badge/Pandas-Data%20Cleaning-150458?logo=pandas)]()
[![ETL](https://img.shields.io/badge/ETL-Pipeline-success)]()
[![Star Schema](https://img.shields.io/badge/Data%20Warehouse-Star%20Schema-blueviolet)]()
[![Business Intelligence](https://img.shields.io/badge/Business-Intelligence-green)]()

</div>

---

## 📖 Project Overview

Retail businesses generate enormous volumes of transactional data every day through customer purchases, product sales, seller operations, logistics, and payment systems. While this data contains valuable business insights, it often exists in raw, inconsistent, and fragmented formats that are difficult to analyze directly.

This project presents a complete **Retail Intelligence Platform** that transforms raw e-commerce transaction data into meaningful business insights through an end-to-end analytics pipeline.

The solution covers the complete analytics lifecycle:

- 📥 Raw Data Collection
- 📊 Exploratory Data Analysis (EDA)
- 🧹 Data Cleaning
- ⚙️ ETL Pipeline using Python
- 🏛️ Star Schema Data Warehouse
- ☁️ Google BigQuery Integration
- 🧠 SQL Business Analysis
- 📈 Interactive Power BI Dashboards

Rather than focusing only on dashboard creation, this project demonstrates how modern Business Intelligence solutions are designed in real-world organizations by integrating Data Engineering, Data Warehousing, SQL Analytics, and Business Intelligence into a single solution.

---

# 🎯 Problem Statement

Retail organizations often struggle with scattered operational data spread across multiple datasets such as customer information, product catalogs, orders, sellers, reviews, and payment transactions.

Without an organized analytics pipeline, decision-makers face several challenges:

- Lack of centralized reporting
- Difficulty tracking sales performance
- Limited visibility into customer purchasing behavior
- Poor understanding of product performance
- Inability to monitor operational efficiency
- Delayed business decision making

The objective of this project is to design an end-to-end Retail Intelligence Platform capable of transforming raw transactional data into meaningful business insights through modern analytics techniques.

---

# 🎯 Business Objectives

The primary objectives of this project include:

- Build a scalable ETL pipeline using Python
- Design a Star Schema Data Warehouse
- Load transformed data into Google BigQuery
- Perform business analysis using SQL
- Develop interactive Power BI dashboards
- Monitor Sales Performance
- Analyze Customer Behavior
- Evaluate Product Performance
- Track Operational Efficiency
- Generate actionable business insights

---

# ✨ Key Features

✔ End-to-End Data Analytics Project

✔ Automated Python ETL Pipeline

✔ Data Cleaning & Feature Engineering

✔ Star Schema Data Warehouse

✔ Google BigQuery Cloud Warehouse

✔ SQL Business Analysis

✔ Interactive Power BI Dashboards

✔ Customer Analytics

✔ Product Analytics

✔ Sales Analytics

✔ Operations & Delivery Analytics

✔ Business KPI Monitoring

✔ Executive Dashboard

---

# 🗂️ Table of Contents

- Project Overview
- Problem Statement
- Business Objectives
- Project Architecture
- Technology Stack
- Dataset Description
- Exploratory Data Analysis
- Data Cleaning
- ETL Pipeline
- Data Warehouse Design
- Star Schema
- Google BigQuery
- SQL Analytics
- Dashboard Overview
- Executive Dashboard
- Sales Analytics
- Customer Analytics
- Product Analytics
- Operations Analytics
- Business Insights
- Folder Structure
- Installation Guide
- Future Enhancements
- Acknowledgements
- Contact

# 🏗️ Project Architecture

The Retail Intelligence Platform follows a modern end-to-end analytics architecture that transforms raw transactional data into interactive business intelligence dashboards.

<p align="center">

```text
                           RAW DATA SOURCES
──────────────────────────────────────────────────────────────────────

 Customers.csv      Orders.csv       Order_Items.csv
 Products.csv       Sellers.csv      Payments.csv
 Reviews.csv        Geolocation.csv

                             │
                             ▼

                  Exploratory Data Analysis (EDA)

                             │
                             ▼

                 Data Cleaning & Preprocessing
          (Missing Values • Duplicates • Outliers)

                             │
                             ▼

                    Python ETL Pipeline
         (Feature Engineering + Data Transformation)

                             │
                             ▼

                   Star Schema Data Warehouse

                    FactSales
                        │
────────────────────────────────────────────────────────
│        │         │         │          │             │
▼        ▼         ▼         ▼          ▼             ▼

DimCustomer   DimProduct   DimSeller   DimDate   DimPayment

                            │
                            ▼

                  Google BigQuery Warehouse

                             │
                             ▼

                     SQL Business Analytics

                             │
                             ▼

                  Interactive Power BI Report

                             │
                             ▼

               Executive Business Decision Making
```

</p>

---

# ⚙️ Technology Stack

| Category | Technologies Used |
|----------|-------------------|
| Programming Language | Python |
| Data Processing | Pandas, NumPy |
| Data Visualization | Matplotlib, Seaborn |
| Cloud Data Warehouse | Google BigQuery |
| Database Query Language | SQL |
| Business Intelligence | Microsoft Power BI |
| ETL | Python |
| Data Warehouse Design | Star Schema |
| Version Control | Git & GitHub |
| Development Environment | VS Code |

---

# 📂 Project Structure

```text
Retail-Intelligence-Platform/
│
├── data/
│   ├── raw/
│   ├── cleaned/
│   └── warehouse/
│
├── docs/
│   ├── images/
│   │   ├── architecture.png
│   │   ├── star_schema.png
│   │   ├── executive_dashboard.png
│   │   ├── sales_dashboard.png
│   │   ├── customer_dashboard.png
│   │   ├── product_dashboard.png
│   │   └── operations_dashboard.png
│
├── eda/
│   └── olist-e2e-analytics-pipeline.ipynb
│
├── etl/
│   ├── create_dim_customer.py
│   ├── create_dim_date.py
│   ├── create_dim_payment.py
│   ├── create_dim_product.py
│   ├── create_dim_seller.py
│   └── create_fact_sales.py
│
├── sql/
│   ├── 01_sales_analysis.sql
│   ├── 02_customer_analysis.sql
│   ├── 03_product_analysis.sql
│   ├── 04_operations_analysis.sql
│   ├── 05_dashboard_views.sql
│
├── dashboards/
│   └── Retail Intelligence Platform.pbix
│
├── requirements.txt
├── README.md
└── LICENSE
```

---

# 📊 Dataset Description

This project is built using the **Brazilian Olist E-commerce Dataset**, which contains transactional information collected from a multi-vendor online marketplace.

The dataset consists of multiple relational tables that simulate a real-world retail business environment.

| Dataset | Description |
|----------|-------------|
| Customers | Customer information including city and state |
| Orders | Order lifecycle and timestamps |
| Order Items | Products purchased within each order |
| Products | Product attributes and physical dimensions |
| Sellers | Seller information and locations |
| Payments | Payment methods and payment values |
| Reviews | Customer review scores |
| Geolocation | Geographic information for customers and sellers |

---

# ⭐ ER Diagram

<p align="center">

<img src="docs/images/ER_diagram.png" width="90%">

</p>



# 📈 Exploratory Data Analysis (EDA)

Before building the analytics pipeline, an extensive Exploratory Data Analysis (EDA) was conducted to understand the dataset and identify potential data quality issues.

The analysis included:

- Understanding dataset structure
- Checking missing values
- Duplicate detection
- Outlier identification
- Data distribution analysis
- Feature relationship analysis
- Timestamp validation
- Revenue distribution
- Customer distribution
- Product category analysis

Several visualizations were created during EDA to gain a deeper understanding of customer purchasing behavior, sales patterns, and operational performance.


---

# 🧹 Data Cleaning & Preprocessing

To ensure analytical accuracy and maintain data quality, multiple preprocessing steps were performed before loading the data into the warehouse.

### Cleaning Operations

- Removed duplicate records
- Handled missing values
- Standardized column names
- Converted timestamp columns to datetime format
- Corrected inconsistent categorical values
- Removed invalid records
- Engineered additional analytical features
- Created surrogate keys
- Optimized data types

These preprocessing steps significantly improved data consistency and prepared the datasets for warehouse modeling and business reporting.

---

# 📊 Data Quality Checks

The following validation checks were performed throughout the ETL process:

- ✅ Duplicate Record Validation
- ✅ Null Value Analysis
- ✅ Referential Integrity Checks
- ✅ Foreign Key Validation
- ✅ Fact Table Row Validation
- ✅ Dimension Table Validation
- ✅ Data Type Verification
- ✅ Business Rule Validation
- ✅ Revenue Consistency Checks
- ✅ Warehouse Loading Verification

# ⭐ Data Warehouse Design

To enable scalable analytical reporting, the cleaned transactional data was transformed into a **Star Schema Data Warehouse**.

The warehouse separates transactional information into one central **Fact Table** surrounded by multiple **Dimension Tables**, improving query performance, reducing redundancy, and simplifying business reporting.

## Why Star Schema?

A Star Schema was selected because it:

- Improves analytical query performance
- Simplifies dashboard development
- Reduces redundant joins
- Supports dimensional analysis
- Follows industry-standard data warehousing practices
- Provides high scalability for future enhancements

---

# ⭐ Star Schema

<p align="center">

<img src="docs/images/star_schema.png" width="90%">

</p>

---

## Fact Table

### FactSales

The FactSales table stores every sales transaction and acts as the central table of the warehouse.

| Column |
|----------|
| order_id |
| order_item_id |
| customer_id |
| seller_id |
| product_id |
| payment_key |
| date_key |
| price |
| freight_value |
| payment_value |
| review_score |
| delivery_days |
| order_status |

---

## Dimension Tables

### 👥 DimCustomer

Contains customer demographic and location information.

| Column |
|----------|
| customer_id |
| customer_city |
| customer_state |

---

### 📦 DimProduct

Contains product attributes.

| Column |
|----------|
| product_id |
| product_category_name |
| product_weight_g |
| product_length_cm |
| product_width_cm |
| product_height_cm |
| product_photos_qty |

---

### 🏪 DimSeller

Contains seller information.

| Column |
|----------|
| seller_id |
| seller_city |
| seller_state |

---

### 📅 DimDate

Provides complete calendar intelligence.

| Column |
|----------|
| date_key |
| full_date |
| year |
| quarter |
| month |
| month_name |
| week |
| day |

---

### 💳 DimPayment

Stores payment information.

| Column |
|----------|
| payment_key |
| payment_type |
| payment_installments |
| payment_sequential |

---

# ⚙️ ETL Pipeline

The ETL process was developed entirely using Python and Pandas.

The pipeline transforms raw transactional data into an analytics-ready warehouse.

The ETL workflow consists of three major stages:

## 1️⃣ Extract

Raw CSV datasets are imported into Python using Pandas.

Datasets include:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation

---

## 2️⃣ Transform

Several transformation operations were performed.

### Data Cleaning

- Removed duplicate records
- Standardized column names
- Converted timestamps
- Removed invalid records
- Treated missing values

### Feature Engineering

Additional analytical columns were created.

Examples include:

- Delivery Days
- Date Key
- Payment Key
- Revenue Measures
- Calendar Attributes

### Data Modeling

Dimension tables were created:

- DimCustomer
- DimSeller
- DimProduct
- DimPayment
- DimDate

The transactional data was transformed into the FactSales table.

---

## 3️⃣ Load

The transformed warehouse tables were exported as CSV files.

These files were then imported into **Google BigQuery** for cloud-based analytics.

---

# 📁 ETL Scripts

| Script | Purpose |
|---------|----------|
| create_dim_customer.py | Creates Customer Dimension |
| create_dim_product.py | Creates Product Dimension |
| create_dim_seller.py | Creates Seller Dimension |
| create_dim_payment.py | Creates Payment Dimension |
| create_dim_date.py | Creates Date Dimension |
| create_fact_sales.py | Creates FactSales Table |

---

# ☁️ Google BigQuery

After completing the ETL process, all warehouse tables were uploaded into Google BigQuery.

BigQuery acts as the centralized cloud data warehouse used for SQL analytics and business reporting.

## Warehouse Tables

- FactSales
- DimCustomer
- DimProduct
- DimSeller
- DimDate
- DimPayment

The warehouse enables:

- High-performance SQL queries
- Centralized analytics
- Business reporting
- Power BI connectivity

---

# 🧠 SQL Business Analytics

Several SQL scripts were developed to answer key business questions.

| SQL File | Purpose |
|-----------|----------|
| 01_sales_analysis.sql | Revenue, Orders & Sales KPIs |
| 02_customer_analysis.sql | Customer Segmentation & Revenue |
| 03_product_analysis.sql | Product Performance Analysis |
| 04_operations_analysis.sql | Delivery & Operational KPIs |
| 05_dashboard_views.sql | Optimized Views for Power BI |

---

## Business Questions Answered

The SQL analysis answers questions such as:

- Which product categories generate the highest revenue?
- Which customer states contribute the most sales?
- Which payment methods are most frequently used?
- Which seller states perform best?
- How long does delivery take on average?
- Which products receive the highest customer ratings?
- How does freight cost vary across product categories?
- What are the monthly sales trends?
- Which customer regions generate the highest Average Order Value?
- Which operational factors influence customer satisfaction?

---

# 🔄 Data Flow

```text
Raw CSV Files
      │
      ▼
Exploratory Data Analysis
      │
      ▼
Data Cleaning
      │
      ▼
Python ETL Pipeline
      │
      ▼
Star Schema Data Warehouse
      │
      ▼
Google BigQuery
      │
      ▼
SQL Analytics
      │
      ▼
Power BI Dashboards
      │
      ▼
Business Insights
```

# 📊 Power BI Dashboard Overview

The final stage of the Retail Intelligence Platform is an interactive **Power BI Business Intelligence Report** built on top of the Google BigQuery Data Warehouse.

The report is designed to provide business stakeholders with a comprehensive view of organizational performance through interactive dashboards.

Each dashboard focuses on a different business domain, enabling users to monitor KPIs, explore trends, and make data-driven decisions.

## Dashboard Features

- 📌 Interactive Slicers
- 📌 Cross-filtering
- 📌 KPI Cards
- 📌 Maps
- 📌 Drill-down Analysis
- 📌 Dynamic Charts
- 📌 Business Intelligence Metrics
- 📌 Responsive Dashboard Design

---

# 📌 Dashboard Navigation

| Dashboard | Purpose |
|-----------|----------|
| 📈 Executive Overview | Overall Business Performance |
| 💰 Sales Analytics | Sales Trends & Revenue Analysis |
| 👥 Customer Analytics | Customer Behavior Analysis |
| 📦 Product Analytics | Product Performance Analysis |
| 🚚 Operations Analytics | Logistics & Operational Performance |

---

# 📈 Executive Overview Dashboard

<p align="center">

<img src="docs/images/executive_dashboard.png" width="100%">

</p>

---

## Dashboard Objective

The Executive Dashboard provides a high-level summary of the overall business performance, allowing executives and decision-makers to quickly monitor the company's health through key performance indicators.

---

## Key Performance Indicators (KPIs)

- 💰 Total Revenue
- 📦 Total Orders
- 👥 Total Customers
- ⭐ Average Review Score

---

## Visualizations

- Monthly Revenue Trend
- Revenue by Customer State (Map)
- Revenue by Product Category
- Top Product Categories
- Monthly Order Trend
- Order Status Distribution

---

## Business Questions Answered

- What is the total business revenue?
- How many orders have been placed?
- Which states contribute the highest revenue?
- Which product categories perform best?
- How are monthly sales changing?
- What is the customer satisfaction level?

---

## Business Value

This dashboard enables executives to monitor the overall business performance without diving into detailed reports.

---

# 💰 Sales Analytics Dashboard

<p align="center">

<img src="docs/images/sales_dashboard.png" width="100%">

</p>

---

## Dashboard Objective

The Sales Analytics Dashboard focuses on monitoring sales performance, identifying high-performing products, understanding revenue trends, and evaluating regional sales performance.

---

## KPIs

- 💰 Total Revenue
- 📦 Total Orders
- 💳 Average Order Value
- 📦 Products Sold

---

## Visualizations

- Monthly Revenue Trend
- Revenue by Product Category
- Revenue by Seller State
- Top Product Categories by Revenue
- Monthly Orders Trend
- Freight Cost by Category

---

## Business Questions Answered

- Which products generate the highest revenue?
- How do monthly sales fluctuate?
- Which seller regions perform best?
- Which product categories drive business growth?
- How much freight cost is associated with different products?

---

## Business Value

Provides detailed sales insights to support revenue optimization and strategic planning.

---

# 👥 Customer Analytics Dashboard

<p align="center">

<img src="docs/images/customer_dashboard.png" width="100%">

</p>

---

## Dashboard Objective

Analyze customer purchasing behavior, geographical distribution, and customer satisfaction to better understand business performance.

---

## KPIs

- 👥 Total Customers
- 💰 Revenue per Customer
- 💳 Average Order Value
- ⭐ Average Review Score

---

## Visualizations

- Customer Growth Trend
- Revenue by Customer State (Map)
- Top Customer States by Revenue
- Average Order Value by Customer State
- Average Review Score by State
- Payment Method Distribution

---

## Business Questions Answered

- Where are the most valuable customers located?
- Which states generate the highest revenue?
- What payment methods are preferred?
- Which regions have higher average order values?
- How satisfied are customers?

---

## Business Value

Helps organizations improve customer engagement, optimize marketing strategies, and identify high-value customer segments.

---

# 📦 Product Analytics Dashboard

<p align="center">

<img src="docs/images/product_dashboard.png" width="100%">

</p>

---

## Dashboard Objective

Evaluate product performance across different categories by analyzing revenue, customer ratings, shipping costs, and physical product characteristics.

---

## KPIs

- 📦 Total Products
- 🛒 Products Sold
- 💰 Average Product Price
- 🚚 Average Freight Cost

---

## Visualizations

- Revenue by Product Category
- Top Product Categories by Revenue
- Average Review Score by Category
- Freight Cost by Category
- Average Product Weight
- Product Dimensions Analysis

---

## Business Questions Answered

- Which product categories perform best?
- Which products generate the highest revenue?
- Which categories have higher shipping costs?
- Which products receive the highest customer ratings?
- How do product dimensions vary across categories?

---

## Business Value

Supports inventory planning, pricing strategies, logistics optimization, and product portfolio management.

---

# 🚚 Operations & Delivery Analytics Dashboard

<p align="center">

<img src="docs/images/operations_dashboard.png" width="100%">

</p>

---

## Dashboard Objective

Monitor operational efficiency by analyzing delivery performance, freight costs, customer reviews, and order fulfillment.

---

## KPIs

- 🚚 Average Delivery Days
- 💰 Total Freight Cost
- 📦 Delivered Orders
- ❌ Cancelled Orders

---

## Visualizations

- Monthly Delivery Trend
- Order Status Distribution
- Average Delivery Days by State
- Freight Cost by Customer State
- Review Score Distribution
- Delivery Days vs Review Score

---

## Business Questions Answered

- Are deliveries improving over time?
- Which states experience longer delivery times?
- Does delivery speed affect customer satisfaction?
- What is the cancellation rate?
- Which regions have the highest freight costs?

---

## Business Value

Enables logistics teams to improve delivery performance, reduce operational costs, and enhance customer satisfaction.

---

# 📈 Key Business Insights

Some of the insights derived from the dashboards include:

- Revenue is concentrated in a small number of high-performing product categories.
- Customer purchasing activity varies significantly across states.
- Credit Card is the most frequently used payment method.
- Freight cost differs considerably between product categories.
- Longer delivery times tend to be associated with lower customer review scores.
- Certain seller regions consistently outperform others in terms of revenue.
- Product dimensions and weight have a measurable impact on freight costs.
- Monthly revenue trends reveal seasonal purchasing patterns.
- Customer satisfaction remains high for delivered orders but declines with delays.
- Executive KPIs provide a concise overview for business decision-making.


# 🚀 Installation & Setup

Follow the steps below to run this project locally.

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/nikhil-12465/retail-intelligence-platform.git
cd retail-intelligence-platform
```

---

## 2️⃣ Create Virtual Environment (Optional)

```bash
python -m venv venv
```

### Windows

```bash
venv\Scripts\activate
```

### Linux / macOS

```bash
source venv/bin/activate
```

---

## 3️⃣ Install Dependencies

```bash
pip install -r requirements.txt
```

---

## 4️⃣ Run ETL Pipeline

Execute the ETL scripts in the following order:

```text
create_dim_customer.py
create_dim_product.py
create_dim_seller.py
create_dim_payment.py
create_dim_date.py
create_fact_sales.py
```

Warehouse tables will be generated inside

```
data/warehouse/
```

---

## 5️⃣ Upload Warehouse Tables

Upload the generated warehouse tables into your Google BigQuery Dataset.

Required Tables

- FactSales
- DimCustomer
- DimProduct
- DimSeller
- DimDate
- DimPayment

---

## 6️⃣ Execute SQL Scripts

Run the SQL scripts inside BigQuery.

```text
01_sales_analysis.sql

02_customer_analysis.sql

03_product_analysis.sql

04_operations_analysis.sql

05_dashboard_views.sql
```

These scripts create analytical queries and reusable views for reporting.

---

## 7️⃣ Connect Power BI

Open

```
Retail Intelligence Platform.pbix
```

Connect Power BI to Google BigQuery.

Refresh the dataset.

The report is now ready for interactive business analysis.

---

# 📈 Skills Demonstrated

### Data Engineering

- ETL Pipeline Development
- Data Cleaning
- Data Transformation
- Feature Engineering
- Data Validation

---

### Data Warehousing

- Star Schema Design
- Fact & Dimension Modeling
- Data Integration
- BigQuery Implementation

---

### SQL Analytics

- Aggregations
- Window Functions
- Common Table Expressions (CTEs)
- Business KPI Analysis
- View Creation
- Performance-Oriented Queries

---

### Business Intelligence

- Interactive Dashboards
- KPI Design
- Data Storytelling
- Business Reporting
- Dashboard Navigation
- Drill-through Analysis
- Maps
- Slicers
- DAX Measures

---

### Python

- Pandas
- NumPy
- Data Wrangling
- ETL Automation
- CSV Processing

---

# 💼 Business Impact

The Retail Intelligence Platform enables organizations to:

- Monitor organizational performance through executive KPIs.
- Track revenue growth across products, customers, and regions.
- Identify high-performing product categories.
- Understand customer purchasing behavior.
- Optimize freight and logistics operations.
- Improve delivery efficiency.
- Support strategic business decision-making through data.

---

# 🔮 Future Enhancements

Future improvements planned for this project include:

- Incremental ETL Pipeline
- Scheduled Data Refresh
- Apache Airflow Workflow Automation
- Docker Containerization
- CI/CD Deployment Pipeline
- Real-time Streaming Analytics
- Predictive Sales Forecasting
- Customer Segmentation using Machine Learning
- Demand Forecasting
- Power BI Service Deployment
- Row-Level Security (RLS)
- Natural Language Query Interface
- Automated Email Reports

---

# 🙏 Acknowledgements

Special thanks to:

- Olist for providing the Brazilian E-commerce Dataset.
- Google Cloud Platform for BigQuery.
- Microsoft Power BI for Business Intelligence.
- The open-source Python ecosystem, including Pandas and NumPy.

---

# 📬 Contact

**Author:** Nikhil Mishra