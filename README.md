<div align="center">

<img src="Assests/hero-banner.svg" alt="CartLedger — Olist E-Commerce Analytics and BI Suite Banner" width="100%"/>

<br/>

<h1>CartLedger</h1>

<p>
  <strong>An end-to-end PostgreSQL Data Warehouse &amp; 6-Page Power BI Executive Intelligence Platform for Brazilian E-Commerce Operations</strong>
</p>

<!-- Status, Stack & Reference Badges -->
<p>
  <img src="https://img.shields.io/badge/PostgreSQL-Relational_Warehouse-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/Power_BI-Fluent2_Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI"/>
  <img src="https://img.shields.io/badge/SQL_Pipeline-5_Stages-118DFF?style=for-the-badge" alt="5-Stage SQL Pipeline"/>
  <img src="https://img.shields.io/badge/BI_Pages-6_Interactive_Views-E66C37?style=for-the-badge" alt="6 Interactive Power BI Pages"/>
  <img src="https://img.shields.io/badge/Version-v1.0.0-12239E?style=for-the-badge" alt="Version v1.0.0"/>
  <img src="https://img.shields.io/badge/Status-Active-1AAB40?style=for-the-badge" alt="Status Active"/>
  <img src="https://img.shields.io/badge/License-MIT_(Template)-197278?style=for-the-badge" alt="License MIT"/>
</p>

<!-- Distinct Custom Action Buttons -->
<p>
  <a href="#installation-and-setup">
    <img src="Assests/btn-get-started.svg" alt="Get Started" height="44"/>
  </a>
  &nbsp;
  <a href="#architecture-and-data-model">
    <img src="Assests/btn-documentation.svg" alt="View Documentation" height="44"/>
  </a>
  &nbsp;
  <a href="#usage-guide">
    <img src="Assests/btn-sql-pipeline.svg" alt="SQL Pipeline" height="44"/>
  </a>
  &nbsp;
  <a href="#dashboard-showcase">
    <img src="Assests/btn-dashboard-tour.svg" alt="Dashboard Tour" height="44"/>
  </a>
</p>

</div>

---

## Table of Contents

- [Project Overview](#project-overview)
- [Visual Brand System](#visual-brand-system)
- [Architecture and Data Model](#architecture-and-data-model)
- [Dashboard Showcase](#dashboard-showcase)
- [Installation and Setup](#installation-and-setup)
- [Usage Guide](#usage-guide)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [License](#license)
- [Contact](#contact)

---

## Project Overview

**CartLedger** transforms the multi-table Brazilian Olist marketplace dataset into a clean, indexed **PostgreSQL relational warehouse** and an executive-ready **Power BI decision support system** ([`Power BI/Report.pbix`](Power%20BI/Report.pbix)).

### What Problem Does It Solve?

Raw marketplace exports suffer from fragmented entity tables, Portuguese category identifiers, duplicate review events per order, multi-installment payment rows, and uncomputed SLA delivery deltas. Without a structured analytical layer, business stakeholders struggle to answer cross-functional questions about revenue trends, late-delivery bottlenecks, regional demand concentration, and seller productivity.

### Key Capabilities & Business Value

| Capability | Implementation | Impact |
| :--- | :--- | :--- |
| **Normalized Relational Core** | 9 tables + 6 foreign key constraints | Enforces strict referential integrity across orders, items, customers, products, sellers, payments, and reviews |
| **Query Acceleration** | 10 targeted B-tree indexes | Speeds up high-cardinality joins on `order_id`, `customer_id`, `product_id`, `seller_id`, and purchase timestamps |
| **BI Semantic Views** | 5 SQL analytical views (`bi_*`) | Translates Portuguese categories to English, deduplicates latest reviews, flags late deliveries, and produces `bi_fact_sales` |
| **Executive Reporting** | 6-page Power BI report (`Report.pbix`) | Surfaces **14.21M** revenue, **99K** orders, **95.42K** customers, **3,095** sellers, and **93.23%** on-time delivery across **27** states |

---

## Visual Brand System

The project's documentation and graphics mirror the **Fluent 2 (`Fluent2-CY26SU11`)** palette and geometric typographic hierarchy configured inside [`Power BI/Report.pbix`](Power%20BI/Report.pbix):

| Swatch | Role | Hex | Typography / Usage |
| :---: | :--- | :--- | :--- |
| ![#118DFF](https://img.shields.io/badge/-%23118DFF-118DFF?style=flat-square) | **Azure Signal** | `#118DFF` | Primary bars, trend lines, table accents, and primary CTAs |
| ![#12239E](https://img.shields.io/badge/-%2312239E-12239E?style=flat-square) | **Deep Cobalt** | `#12239E` | Prior-year comparisons (`Revenue LY`), gradient backdrops |
| ![#197278](https://img.shields.io/badge/-%23197278-197278?style=flat-square) | **Logistics Teal** | `#197278` | Semantic SQL view badges, category distribution highlights |
| ![#E66C37](https://img.shields.io/badge/-%23E66C37-E66C37?style=flat-square) | **Warm Coral** | `#E66C37` | SLA / late-order callouts and dashboard tour CTA |
| ![#242424](https://img.shields.io/badge/-%23242424-242424?style=flat-square) | **Charcoal Ink** | `#242424` | `DIN` titles, `Segoe UI Semibold` KPI callouts, `Consolas` SQL blocks |

---

## Architecture and Data Model

<div align="center">
  <img src="Assests/architecture.svg" alt="PostgreSQL to Power BI Architecture Diagram" width="100%"/>
</div>

### 5-Stage SQL Warehouse Pipeline

1. **Schema Creation ([`SQL/1_Create_Tabel.sql`](SQL/1_Create_Tabel.sql))** — Drops and recreates 9 base tables with primary keys on `olist_customers_dataset`, `olist_products_dataset`, `olist_sellers_dataset`, `olist_orders_dataset`, and `product_category_name_translation` (preserving `olist_geolocation_dataset` without a PK for multi-coordinate zip prefixes).
2. **Referential Constraints ([`SQL/2_Foreginkey_add.sql`](SQL/2_Foreginkey_add.sql))** — Applies 6 foreign key constraints linking orders to customers, items to orders/products/sellers, payments to orders, and reviews to orders.
3. **Bulk CSV Ingestion ([`SQL/3_add_csv_data.sql`](SQL/3_add_csv_data.sql))** — Loads raw CSV files via `psql` `\copy` commands in parent-to-child order.
4. **Performance Indexing ([`SQL/4_index_add.sql`](SQL/4_index_add.sql))** — Builds 10 B-tree indexes across join keys, `order_purchase_timestamp`, and `customer_state`.
5. **BI Analytical Views ([`SQL/5_Views_Create.sql`](SQL/5_Views_Create.sql))** — Creates 5 ready-to-query views culminating in `bi_fact_sales`:
   - `bi_dim_product`: English category translation (`COALESCE`) + calculated product `volume_cm3`
   - `bi_fact_review_latest`: Deduplicates reviews to the most recent entry per `order_id` via `DISTINCT ON`
   - `bi_fact_order`: Computes `purchase_date`, `purchase_month`, `delivery_days`, and binary `is_late` SLA indicator
   - `bi_payments_order`: Aggregates total order payment value, max installments, and primary payment method
   - `bi_fact_sales`: Star-joined analytical view consumed alongside `DimDate` in `Power BI/Report.pbix`

---

## Dashboard Showcase

All six interactive report pages captured in [`Assests/`](Assests/) provide drill-down filtering across time, geography, category, logistics, and seller performance.

### 1. OverView — Executive Performance Command Center

> **Observed KPIs:** `14.21M` Revenue · `99K` Orders · `95K` Customers · `144.01` AOV · `93.23%` On-time % · `253.07%` YoY %

- Tracks the **Monthly Business Performance Trend**, **Order Status Distribution** (`96K` / `97.78%` delivered), and **Monthly On-Time Delivery Performance**.
- Ranks top revenue categories (`health_beauty` `1.30M`, `watches_gifts` `1.25M`, `bed_bath_table` `1.09M`) alongside a **State-wise Business Performance** map.

<div align="center">
  <img src="Assests/1.png" alt="Power BI OverView Page" width="95%"/>
</div>

---

### 2. Sales — Revenue Trajectory & Category Matrix

- Compares **Monthly Revenue vs Previous Year (`Revenue` vs `Revenue LY`)**, **Year-to-Date Revenue Trend**, and **Rolling 30-Day Revenue Performance** (`7,20,684.56`).
- Includes an interactive **Select Reporting Month** slicer and a **Year-Month × Category** matrix reporting `Revenue`, `Orders`, and `AOV`.

<div align="center">
  <img src="Assests/2.png" alt="Power BI Sales Page" width="95%"/>
</div>

---

### 3. Category & Product — Catalog Assortment & Contribution

> **Observed KPIs:** `74` Total Categories · `32,951` Total Products

- Visualizes portfolio concentration via a **Revenue Contribution by Product Category** treemap and **Category-wise Sales Performance Analysis** bubble plot.
- Surfaces a sortable **Category-wise Performance Summary** table pairing `Revenue`, `Orders`, `AOV`, and `On-time %`.

<div align="center">
  <img src="Assests/3.png" alt="Power BI Category and Product Page" width="95%"/>
</div>

---

### 4. Customers — Regional & City Demand Footprint

> **Observed KPIs:** `95.42K` Total Customers · `27` Customer States

- Highlights demand concentration in **São Paulo (`SP`: `5.4M`, `sao paulo`: `2.01M`)**, **Rio de Janeiro (`RJ`: `1.9M`)**, and **Minas Gerais (`MG`: `1.6M`)**.
- Pairs a **Geographical Customer & Sales Distribution** map with a **State-wise Category Performance Analysis** matrix.

<div align="center">
  <img src="Assests/4.png" alt="Power BI Customers Page" width="95%"/>
</div>

---

### 5. Delivery & Logistic — SLA Bottlenecks & Late-Order Diagnostics

> **Observed KPIs:** `93.23%` On-time % · `6,534` Late Orders

- Identifies category lead-time leaders (`office_furniture` averaging `20` days) and states with the highest late delivery rates (`BA` `12.16%`, `RJ` `12.11%`, `ES` `10.73%`).
- Breaks down **Average Delivery Time by State** (`RR` `28`, `AP` `28`, `AM` `26` days) and tracks **Monthly Late Order Trend**.

<div align="center">
  <img src="Assests/5.png" alt="Power BI Delivery and Logistic Page" width="95%"/>
</div>

---

### 6. Review (Seller Performance) — Marketplace Supply & Geographic Reach

> **Observed KPIs:** `3,095` Sellers · `4,591.03` Revenue per Seller

- Evaluates **State-wise Seller Revenue Contribution** (`SP`: `9,130,987.53`, `PR`: `1,325,270.22`, `MG`: `1,059,098.32`) and **Category-wise Seller Performance Summary**.
- Maps marketplace supply density via **Geographical Seller Performance**. *(Note: This page tab is labeled `Review` in [`Report.pbix`](Power%20BI/Report.pbix) and surfaces seller performance insights.)*

<div align="center">
  <img src="Assests/6.png" alt="Power BI Review and Seller Performance Page" width="95%"/>
</div>

---

## Installation and Setup

### Prerequisites

- **PostgreSQL 14+** (with `psql` CLI or pgAdmin 4 PSQL Tool)
- **Microsoft Power BI Desktop** (Windows, supporting `.pbix` format `1.32` / `Fluent2` themes)
- **Olist Brazilian E-Commerce Dataset** CSV files (9 source CSVs from Kaggle)

### Step-by-Step Setup

1. **Clone the repository**

   ```bash
   git clone https://github.com/DhruvPanchal0312/CartLedger.git
   cd CartLedger
   ```

2. **Create the PostgreSQL target database**

   ```bash
   createdb -U postgres olist_ecommerce
   ```

3. **Configure local CSV paths in [`SQL/3_add_csv_data.sql`](SQL/3_add_csv_data.sql)**

   Before running step 3, update the hardcoded local file paths (`C:/Users/asus/Downloads/archive (2)/...`) in [`SQL/3_add_csv_data.sql`](SQL/3_add_csv_data.sql) to match the directory containing your downloaded Olist CSV files.
   - *Optional:* Uncomment the `olist_geolocation_dataset` `\copy` statement on line 5 if you wish to load raw geolocation coordinates.
   - *Tip:* Line 21 runs `select * from olist_customers_dataset;`—consider replacing it with `SELECT COUNT(*) FROM olist_customers_dataset;` for faster console output on large loads.

4. **Execute the 5-stage SQL pipeline in order**

   ```bash
   psql -U postgres -d olist_ecommerce -f SQL/1_Create_Tabel.sql
   psql -U postgres -d olist_ecommerce -f SQL/2_Foreginkey_add.sql
   psql -U postgres -d olist_ecommerce -f SQL/3_add_csv_data.sql
   psql -U postgres -d olist_ecommerce -f SQL/4_index_add.sql
   psql -U postgres -d olist_ecommerce -f SQL/5_Views_Create.sql
   ```

   > **Note:** Because [`SQL/3_add_csv_data.sql`](SQL/3_add_csv_data.sql) uses the `psql` client meta-command `\copy`, run it via `psql` (or pgAdmin's PSQL Tool) rather than a standard SQL query editor.

5. **Connect Power BI Desktop**
   - Open [`Power BI/Report.pbix`](Power%20BI/Report.pbix) in **Power BI Desktop**.
   - Navigate to **Home → Transform data → Data source settings**.
   - Update the PostgreSQL server/database connection (`olist_ecommerce`) and enter your credentials.
   - Click **Refresh** on the Home ribbon to sync visuals with `public.bi_fact_sales`.

---

## Usage Guide

### 1. Querying the BI Views Directly in SQL

Verify the warehouse pipeline and run custom analytical queries against the views defined in [`SQL/5_Views_Create.sql`](SQL/5_Views_Create.sql):

```sql
-- Top 10 revenue-generating categories with order counts and late delivery rate
SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(price + freight_value), 2) AS gross_item_revenue,
    ROUND(100.0 * AVG(is_late), 2) AS late_delivery_pct
FROM bi_fact_sales
WHERE order_status = 'delivered'
GROUP BY category
ORDER BY gross_item_revenue DESC
LIMIT 10;
```

```sql
-- Inspect order-level primary payment methods and average installments
SELECT
    order_payment_type,
    COUNT(*) AS orders,
    ROUND(AVG(order_payment_value), 2) AS avg_payment_value,
    ROUND(AVG(order_payment_installments), 2) AS avg_installments
FROM bi_payments_order
GROUP BY order_payment_type
ORDER BY orders DESC;
```

```sql
-- Check latest deduplicated customer review scores by customer state
SELECT
    fo.customer_state,
    COUNT(rl.order_id) AS reviewed_orders,
    ROUND(AVG(rl.review_score), 2) AS avg_review_score
FROM bi_fact_order fo
JOIN bi_fact_review_latest rl ON rl.order_id = fo.order_id
GROUP BY fo.customer_state
ORDER BY reviewed_orders DESC;
```

### 2. Navigating the Power BI Report

- **Cross-Filtering:** Click any state bubble on the Brazil map (`OverView` / `Customers` / `Review`) or any category bar/treemap tile to cross-filter all KPIs on that page.
- **Time-Series Slicing:** On the **Sales** tab, use the **Select Reporting Month** slicer (`2016-09` onward) to isolate monthly revenue against `Revenue LY` and `Rolling 30-Day Revenue Performance`.
- **SLA Drill-Down:** On the **Delivery & Logistic** tab, filter by category or state to pinpoint fulfillment bottlenecks driving the `6,534` late orders.

---

## Project Structure

```text
CartLedger/
├── Assests/
│   ├── 1.png                   # Power BI screenshot: OverView
│   ├── 2.png                   # Power BI screenshot: Sales
│   ├── 3.png                   # Power BI screenshot: Category & Product
│   ├── 4.png                   # Power BI screenshot: Customers
│   ├── 5.png                   # Power BI screenshot: Delivery & Logistic
│   ├── 6.png                   # Power BI screenshot: Review (Seller Performance)
│   ├── architecture.svg        # Custom SVG end-to-end architecture diagram
│   ├── btn-dashboard-tour.svg  # Custom SVG CTA button: Dashboard Tour
│   ├── btn-documentation.svg   # Custom SVG CTA button: View Documentation
│   ├── btn-get-started.svg     # Custom SVG CTA button: Get Started
│   ├── btn-sql-pipeline.svg    # Custom SVG CTA button: SQL Pipeline
│   └── hero-banner.svg         # Custom SVG branded header banner
├── Power BI/
│   └── Report.pbix             # 6-page Power BI Desktop workbook (Fluent 2 theme)
├── SQL/
│   ├── 1_Create_Tabel.sql      # 9 relational base tables & primary keys
│   ├── 2_Foreginkey_add.sql    # 6 foreign key constraints
│   ├── 3_add_csv_data.sql      # Bulk CSV ingestion script (\copy)
│   ├── 4_index_add.sql         # 10 performance B-tree indexes
│   └── 5_Views_Create.sql      # 5 BI-ready views (bi_fact_sales, bi_fact_order, etc.)
└── README.md                   # Project documentation
```

---

## Contributing

Contributions, schema optimizations, DAX enhancements, and new Power BI visuals are welcome!

> *Note: A standalone `CONTRIBUTING.md` file is not yet included in this repository—follow the guidelines below when opening a pull request.*

1. **Fork** the repository and create a descriptive feature branch (`git checkout -b feat/add-review-sentiment-visual`).
2. **Follow SQL Conventions:** Keep scripts idempotent (`DROP ... IF EXISTS` / `CREATE OR REPLACE VIEW` / `CREATE INDEX IF NOT EXISTS`) and document complex joins or business rules with inline SQL comments.
3. **Verify Pipeline Execution:** Re-run `SQL/1_Create_Tabel.sql` through `SQL/5_Views_Create.sql` against a clean PostgreSQL database before committing.
4. **Update Visual Assets:** If you modify [`Power BI/Report.pbix`](Power%20BI/Report.pbix), attach updated screenshots in [`Assests/`](Assests/) and summarize changes to DAX measures or relationships in your pull request description.
5. **Open a Pull Request** detailing what problem your change solves and how it was tested.

---

## License

This project's SQL scripts, architecture graphics, and Power BI report template are structured for release under the **MIT License**.

> *Note: No `LICENSE` file is currently committed in the project root. Add a standard `LICENSE` file before publishing publicly. The underlying Olist Brazilian E-Commerce CSV files remain subject to the original dataset's license terms on Kaggle.*

---

## Contact

Have questions, feedback, or collaboration ideas? Reach out using the channels below:

| Channel | Details |
| :--- | :--- |
| **Maintainer** | Dhruv Panchal |
| **Email** | [dhruvldrp0312@gmail.com](mailto:dhruvldrp0312@gmail.com) |
| **GitHub** | [`@DhruvPanchal0312`](https://github.com/DhruvPanchal0312) |

<div align="center">
  <sub>Built with PostgreSQL &amp; Power BI • Branded with the Fluent 2 Analytics Palette</sub>
</div>
