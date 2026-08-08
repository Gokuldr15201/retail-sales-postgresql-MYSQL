# Retail Sales Data Analysis using PostgreSQL

## 📌 Project Overview

This project analyzes a retail sales dataset using **PostgreSQL and SQL** to understand customer activity, order performance, product ordering patterns, revenue, and payment methods.

The project focuses on writing practical SQL queries to answer common business questions and demonstrate core SQL skills used in Data Analyst roles.

---

## 🎯 Project Objectives

The main objectives of this project are:

* Analyze overall customer, order, and product data
* Calculate total and average revenue metrics
* Identify highest and lowest order values
* Analyze customer-wise spending
* Analyze product ordering patterns
* Identify products that have not been ordered
* Analyze payment methods
* Perform state-wise revenue analysis
* Practice SQL joins, aggregation, grouping, filtering, and subqueries

---

## 🛠️ Tools & Technologies

* **PostgreSQL**
* **SQL**
* **pgAdmin 4**

---

## 🗄️ Database Structure

The project contains the following tables:

| Table              | Description                            |
| ------------------ | -------------------------------------- |
| `customers_master` | Stores customer information            |
| `product_master`   | Stores product information             |
| `order_master`     | Stores order information               |
| `order_items`      | Stores products included in each order |
| `payments`         | Stores payment information             |

### Table Relationships

```text
customers_master
       │
       │ customer_id
       ▼
order_master
       │
       ├──────────────► payments
       │
       │ order_id
       ▼
order_items
       │
       │ product_id
       ▼
product_master
```

The `customer_id`, `order_id`, and `product_id` fields are used to connect related tables.

---

## 📊 SQL Concepts Used

The project demonstrates the following SQL concepts:

### Basic SQL

* `SELECT`
* `WHERE`
* `DISTINCT`
* `ORDER BY`
* `LIMIT`

### Aggregate Functions

* `COUNT()`
* `SUM()`
* `AVG()`
* `MAX()`
* `MIN()`

### Grouping & Filtering

* `GROUP BY`
* `HAVING`

### Joins

* `INNER JOIN`
* `LEFT JOIN`

### Other SQL Concepts

* Subqueries
* `NOT IN`
* `CASE WHEN`
* `DATE_TRUNC()`
* Primary Keys
* Foreign Keys

---

## 🔍 Analysis Performed

### 1. Basic Business Metrics

Calculated:

* Total customers
* Total orders
* Total products
* Total revenue
* Average order value
* Highest order value
* Lowest order value

Example results from the dataset:

| Metric              |    Value |
| ------------------- | -------: |
| Total Customers     |       19 |
| Total Orders        |       19 |
| Total Products      |       30 |
| Total Revenue       | ₹335,331 |
| Average Order Value |  ₹17,649 |
| Highest Order       | ₹119,999 |
| Lowest Order        |     ₹149 |

---

### 2. Customer Analysis

Customer and order tables were joined using `customer_id` to analyze customer spending.

The analysis identifies:

* Customer-wise total spending
* Customers with orders
* Top customers based on total spending
* Customer counts by city/state

Example:

```sql
SELECT c.customer_id,
       c.customer_name,
       SUM(o.total_amount) AS total_spent
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;
```

---

### 3. Product Analysis

The `product_master` and `order_items` tables were analyzed to understand product ordering patterns.

The analysis includes:

* Number of times each product was ordered
* Most ordered products
* Products that have not been ordered
* Product-level ordering activity

A `LEFT JOIN` was used to identify products with zero orders.

---

### 4. Payment Analysis

Payment data was analyzed using `GROUP BY` and `COUNT()`.

The analysis identifies:

* Payment methods used
* Number of orders/payments for each payment method
* Payment status distribution

Example:

```sql
SELECT payment_method,
       COUNT(*) AS order_count
FROM payments
GROUP BY payment_method
ORDER BY order_count DESC;
```

---

### 5. State-wise Revenue Analysis

Customer and order data were joined to calculate revenue by state.

```sql
SELECT c.state,
       SUM(o.total_amount) AS total_revenue
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.state
ORDER BY total_revenue DESC;
```

This helps compare revenue contribution across different states.

---

## 📸 Project Screenshots

### Database Tables

![Database Tables](screenshots/01_database_tables.png)

### Basic Business Analysis

![Basic Analysis](screenshots/02_basic_analysis.png)

### Customer Analysis

![Customer Analysis](screenshots/03_customer_analysis.png)

### Product Analysis

![Product Analysis](screenshots/04_product_analysis.png)

### Payment Analysis

![Payment Analysis](screenshots/05_payment_analysis.png)

### Final Business Analysis

![Final Business Analysis](screenshots/06_final_business_analysis.png)

---

## 💡 Key Findings

Based on the SQL analysis performed:

* The dataset contains **19 customers**.
* There are **19 orders**.
* The product catalog contains **30 products**.
* Total order revenue is **₹335,331**.
* The average order value is **₹17,649**.
* The highest order value is **₹119,999**.
* The lowest order value is **₹149**.
* Customer spending can be compared using customer-wise aggregation.
* Product ordering activity can be analyzed using the `order_items` table.
* Products with no orders can be identified using `LEFT JOIN` or subqueries.
* Payment methods can be compared using grouped counts.
* State-wise revenue can be calculated by joining customer and order data.

---

## 📁 Project Structure

```text
retail-sales-postgresql/
│
├── README.md
│
├── sql/
│   └── retail_sales_analysis.sql
│
├── screenshots/
│   ├── 01_database_tables.png
│   ├── 02_basic_analysis.png
│   ├── 03_customer_analysis.png
│   ├── 04_product_analysis.png
│   ├── 05_payment_analysis.png
│   └── 06_final_business_analysis.png
│
└── data/
    └── README.md
```

---

## ▶️ How to Run the Project

### Step 1 — Create the Database

Create a PostgreSQL database using pgAdmin.

### Step 2 — Create the Tables

Run the table creation queries from the SQL file.

### Step 3 — Insert the Dataset

Insert the customer, product, order, order item, and payment data.

### Step 4 — Run the Analysis Queries

Open:

```text
sql/retail_sales_analysis.sql
```

Run the queries in PostgreSQL/pgAdmin.

### Step 5 — Review the Results

The SQL queries generate results for customer analysis, product analysis, payment analysis, revenue analysis, and other business questions.

---

## 📄 SQL File

The complete SQL queries used for this project are available in:

```text
sql/retail_sales_analysis.sql
```

The file contains the SQL analysis performed throughout the project.

---

## 🚀 Skills Demonstrated

This project demonstrates practical experience with:

* PostgreSQL
* SQL querying
* Data aggregation
* Data grouping
* Data filtering
* Relational database concepts
* Primary and foreign keys
* Table joins
* Subqueries
* Business-oriented data analysis
* Extracting insights from structured data

---

## 📌 Future Improvements

Possible extensions for this project include:

* Creating an interactive **Power BI dashboard**
* Adding monthly sales trends
* Creating product-category analysis
* Adding customer segmentation
* Analyzing repeat customers
* Creating revenue and order KPIs
* Building a complete end-to-end data analytics portfolio project

---

## 👤 Author

**Gokul Ananth**

**BCA | Aspiring Data Analyst**

Skills: SQL • PostgreSQL • Excel • Power BI • Tableau
