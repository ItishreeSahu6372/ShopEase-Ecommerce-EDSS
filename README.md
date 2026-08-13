
# ShopEase E-Commerce Executive Decision Support System

> A dynamic Excel-based Executive Decision Support System that transforms e-commerce data into interactive business insights, priorities, and recommended actions.

> **Note:** ShopEase is a fictional e-commerce company created for this project. The analysis uses the publicly available Brazilian E-Commerce Public Dataset by Olist.

<p align="center">
  <img src="images/home_page.png" alt="ShopEase EDSS Home Page" width="900">
</p>

---

## 📊 Project Highlights

- 🗄️ **MySQL** relational database for structured e-commerce data
- 🔎 **SQL analysis** for business-focused exploration and validation
- 🧩 **Excel Data Model** connecting multiple related tables
- 📈 **4 interactive dashboards** for Executive, Sales, Customer and Product analysis
- 🎛️ **Slicers & Timeline** for interactive filtering
- 🔗 **Dashboard navigation** through a dedicated Home page
- 🧠 **Dynamic Decision Support System** for converting metrics into business actions
- 🎯 **Priority → Action → Expected Impact** using rule-based logic
  
---
## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| **MySQL** | Relational database and data storage |
| **SQL** | Data cleaning, validation and business analysis |
| **Microsoft Excel** | Data modeling, PivotTables and dashboard development |
| **Excel Data Model** | Connecting and analyzing multiple related tables |
| **PivotTables** | Dynamic aggregation and KPI generation |
| **Slicers & Timeline** | Interactive dashboard filtering |
| **Excel Formulas** | Dynamic decision-support rules and recommendations |
| **GitHub** | Version control and project documentation |

---

## 🏗️ System Architecture

<p align="center">
  <img src="images/system_architecture.png" alt="ShopEase EDSS System Architecture" width="900">
</p>

### End-to-End Flow

**Olist Dataset → MySQL → SQL Analysis → Excel Data Model → PivotTables → Dashboards → Decision Support**

---

## 📈 Dashboard Suite

| Dashboard | Focus |
|---|---|
| **Executive** | Overall business performance and key KPIs |
| **Sales** | Revenue, trends, states, cities and seller performance |
| **Customer** | Customer distribution, acquisition and reviews |
| **Product** | Product categories and revenue performance |
| **Decision Support** | Priorities, recommended actions and expected impact |

<p align="center">
  <img src="images/dashboard_suite.png" alt="ShopEase Dashboard Suite" width="900">
</p>

---

## 🧠 Dynamic Decision Support

The project extends traditional dashboard reporting with a rule-based decision-support layer.

The system evaluates business evidence across four areas:

**Sales · Customer Experience · Product · Payments**

It converts changing business metrics into:

**Priority → Recommended Action → Expected Business Impact**

The decision-support layer uses Excel formulas and PivotTable-linked values so that recommendations respond to changes in the underlying analytical results.

---

### Dynamic Workflow

```text
Underlying Data
      ↓
MySQL / Excel Data Model
      ↓
PivotTables
      ↓
Slicers & Timeline
      ↓
Updated KPIs & Charts
      ↓
Decision-Support Metrics
      ↓
Priority & Recommended Action
```
---


## 💼 Business Value

ShopEase EDSS helps management answer questions such as:

- Where is revenue concentrated?
- Which product categories generate the most revenue?
- How are customers distributed geographically?
- What is the overall customer review experience?
- Which payment methods dominate transactions?
- Which business areas require attention?
- What action can be considered based on the available evidence?

The project moves beyond:

**"What happened?"**

towards:

**"What should we pay attention to, and what action can be considered?"**

---


### Repository Structure
``` text
ShopEase-Ecommerce-EDSS/
│
├── README.md
├── LICENSE
│
├── database/
│       └── 05_business_queries/
|            ├──  01_executive_kpis.sql
│            ├── 02_sales_analysis.sql
│            ├── 03_customer_analysis.sql
│            ├── 04_data_cleaning.sql
│            ├── 04_product_seller_analysis.sql
│            ├── 05_reviews_operations.sql
|   ├── 01_create_tables.sql
│   ├── 02_load_data
|   ├── 03_data_profiling
|   ├── 04_data_cleaning
│   └── import_view.sql
│
├── documentation/
│   ├── Data_Cleaning_Log.xlsx
│   └── Data_Quality_Report.docx
│
├── excel/
│   └── EDSS-ShopEase.xlsx
│
└── images/
    ├── home_page.png
    ├── system_architecture.png
    ├── Excel_Data_Model.png
    ├── dashboard_suite.png
    └── decision_support.png
```
---

## 👤 Author

**Itishree Sahu**

B.Tech Computer Science & Engineering  
Data Analytics & Business Intelligence

---

## 📄 License

This project is licensed under the **MIT License**.

See the [LICENSE](LICENSE) file for details.
