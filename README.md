# E-commerce_Data_Warehousing
🛒 E-Commerce Data Warehousing Using SQL

A SQL-based Data Warehouse project designed to organize e-commerce data and support business analysis and reporting.

---

📌 1. Project Overview

This project focuses on designing and developing an E-commerce Data Warehouse using SQL and MySQL.

The goal is to transform raw customer, product, and sales data into structured warehouse tables to support analytical reporting and business decision-making.

Project Objectives

- Build a structured data warehouse.
- Organize raw data using staging and ODS layers.
- Design fact and dimension tables.
- Implement a Star Schema.
- Create a Data Mart for analytical reporting.
- Generate meaningful business insights using SQL.

---

🏗️ 2. Project Architecture

The project follows a layered Data Warehouse architecture.

       SOURCE DATA
   ┌───────────────────┐
   │ Customers Dataset │
   │ Products Dataset  │
   │ Sales Dataset     │
   └─────────┬─────────┘
             │
             ▼
   ┌───────────────────┐
   │   STAGING LAYER   │
   │  Raw Data Storage │
   └─────────┬─────────┘
             │
             ▼
   ┌───────────────────┐
   │     ODS LAYER     │
   │ Operational Data  │
   │      Storage      │
   └─────────┬─────────┘
             │
             ▼
   ┌───────────────────┐
   │ DATA WAREHOUSE    │
   │                   │
   │ Dimension Tables  │
   │ Fact Tables       │
   └─────────┬─────────┘
             │
             ▼
   ┌───────────────────┐
   │     DATA MART     │
   │ Analytical Data   │
   └─────────┬─────────┘
             │
             ▼
   ┌───────────────────┐
   │ BUSINESS ANALYSIS │
   │ SQL Reports       │
   │ Business Insights │
   └───────────────────┘

---

🗄️ 3. Data Warehouse Design

The Data Warehouse is organized into multiple layers.

Layer| Purpose
Staging| Store incoming raw datasets
ODS| Organize operational data
Dimension| Store descriptive business information
Fact| Store measurable business transactions
Data Mart| Prepare data for analytical reporting

Main Data Sources

- Customers Dataset
- Products Dataset
- Sales Dataset

Example Tables

- "ods_customers"
- "ods_sales"
- "dim_customers"

Additional fact and dimension tables are defined in the SQL implementation scripts.

---

⭐ 4. Star Schema Design

The Star Schema organizes business measurements into a central fact table connected to dimension tables.

Conceptual Design

             ┌──────────────────┐
             │ DIM_CUSTOMERS    │
             │------------------│
             │ Customer_ID (PK) │
             │ Customer_Name    │
             └────────┬─────────┘
                      │
                      │
┌─────────────────┐   │   ┌─────────────────┐
│ DIM_PRODUCTS    │   │   │ DIM_DATE        │
│-----------------│   │   │-----------------│
│ Product_ID (PK) │   │   │ Date_ID (PK)    │
│ Product_Name    │   │   │ Date            │
└────────┬────────┘   │   └────────┬────────┘
         │            │            │
         └────────────┼────────────┘
                      │
              ┌───────▼────────┐
              │ FACT_SALES     │
              │----------------│
              │ Sales_ID (PK)  │
              │ Customer_ID FK │
              │ Product_ID FK  │
              │ Date_ID FK     │
              │ Sales Amount   │
              └────────────────┘

Note: This is a conceptual Star Schema. Verify the actual column names and relationships against your implemented SQL tables.

Benefits

- Simplifies analytical queries.
- Improves reporting structure.
- Supports business performance analysis.
- Makes fact-to-dimension relationships easier to understand.

---

⚙️ 5. SQL Implementation Workflow

The project is implemented using separate SQL scripts.

Step| SQL Script| Description
01| "01_create_database.sql"| Create database
02| "02_staging_tables.sql"| Create staging tables
03| "03_ods_tables.sql"| Create ODS tables
04| "04_dimension_tables.sql"| Create dimension tables
05| "05_fact_tables.sql"| Create fact tables
06| "06_data_mart.sql"| Create analytical Data Mart

Implementation Process

1. Create the database.
2. Create staging tables.
3. Import source datasets.
4. Populate ODS tables.
5. Create dimension tables.
6. Create fact tables and establish relationships.
7. Develop the Data Mart.
8. Execute analytical SQL queries.

---

📸 6. Project Screenshots

Screenshots demonstrate the implementation and execution of the project.

Database Creation

"Database Creation" (screenshots/01_create_database.png)

Staging Tables

"Staging Tables" (screenshots/02_staging_table.png)

ODS Tables

"ODS Tables" (screenshots/03_ods_table.png)

Dimension Tables

"Dimension Tables" (screenshots/04_dim_table.png)

Fact Tables

"Fact Tables" (screenshots/05_fact_table.png)

---

📊 7. Project Results & Business Insights

The Data Warehouse is designed to support the following business analysis:

Sales Analysis

- Calculate total sales revenue.
- Identify sales trends.
- Analyze sales performance.

Customer Analysis

- Identify high-value customers.
- Analyze customer purchasing patterns.
- Understand customer contribution to revenue.

Product Analysis

- Identify top-selling products.
- Compare product sales performance.
- Analyze product-level revenue.

Business Value

The structured Data Warehouse provides a foundation for organizing e-commerce data and generating useful business reports.

Add actual query results, measured metrics, and verified findings here after executing your analytical SQL queries.

---

🚀 8. How to Run This Project

Prerequisites

- MySQL Server
- MySQL Workbench
- Basic SQL knowledge

Step 1: Clone the Repository

git clone https://github.com/guruprasath-us/Ecommerce-Data-Warehousing.git

Step 2: Open MySQL Workbench

Connect to your local MySQL Server.

Step 3: Execute SQL Scripts

Open and execute the SQL scripts in the following order:

1. "01_create_database.sql"
2. "02_staging_tables.sql"
3. "03_ods_tables.sql"
4. "04_dimension_tables.sql"
5. "05_fact_tables.sql"
6. "06_data_mart.sql"

Step 4: Import Datasets

Import the customer, product, and sales datasets into their corresponding staging tables.

If your source files are Excel workbooks, export them as CSV first when using MySQL's CSV import workflow.

Step 5: Verify Tables

Execute:

SHOW DATABASES;

SHOW TABLES;

SELECT * FROM ods_customers LIMIT 10;

SELECT * FROM ods_sales LIMIT 10;

Check that the imported data and tables are correct.

Step 6: Perform Business Analysis

Run your analytical SQL queries against the Data Mart to generate business insights.

---

🛠️ 9. Technologies Used

- SQL
- MySQL
- MySQL Workbench
- Microsoft Excel
- GitHub

---

📁 10. Project Structure

Ecommerce-Data-Warehousing/
│
├── README.md
│
├── datasets/
│   ├── customers.xlsx
│   ├── products.xlsx
│   └── sales.xlsx
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_staging_tables.sql
│   ├── 03_ods_tables.sql
│   ├── 04_dimension_tables.sql
│   ├── 05_fact_tables.sql
│   └── 06_data_mart.sql
│
└── screenshots/
    ├── 01_create_database.png
    ├── 02_staging_table.png
    ├── 03_ods_table.png
    ├── 04_dim_table.png
    └── 05_fact_table.png

---

👨‍💻 Author

Guru Prasath S.

Aspiring Data Scientist | Data Analytics | SQL | Python | Machine Learning

GitHub: https://github.com/guruprasath-us

---

⭐ If you find this project useful, consider giving it a star!

Thank you for visiting my project!
