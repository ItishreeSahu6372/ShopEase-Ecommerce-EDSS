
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

The project goes beyond conventional dashboard reporting by adding a **rule-based decision-support layer**.

<p align="center">
  <img src="images/decision_support.png" alt="ShopEase Dynamic Decision Support" width="900">
</p>

The system evaluates selected business metrics across four areas:

**Sales · Customer Experience · Product · Payments**

### Decision Flow

```text
Business Metric
      ↓
Priority Evaluation
      ↓
High / Medium / Stable
      ↓
Recommended Action
      ↓
Expected Business Impact
