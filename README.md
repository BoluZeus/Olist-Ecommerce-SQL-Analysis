# 🛒 Olist Brazilian E-Commerce SQL Analysis

> A comprehensive SQL analysis of **100,000+ orders** from Olist, Brazil's largest e-commerce platform — uncovering revenue patterns, customer behaviour, delivery performance, and seller quality.

---

## 📋 Table of Contents

- [Project Overview](#-project-overview)
- [Dataset](#-dataset)
- [Tools Used](#-tools-used)
- [Database Schema](#-database-schema)
- [Business Questions & Findings](#-business-questions--findings)
- [Key Insights](#-key-insights)
- [Recommendations](#-recommendations)
- [How to Run](#-how-to-run)

---

## 🔍 Project Overview

Olist is a Brazilian e-commerce marketplace connecting small businesses to major retail channels. This project analyses their transactional data across **2016–2018**, covering:

- Revenue by product category
- Top customers by spend
- Sales performance by state
- Delivery time analysis
- Payment method preferences
- Monthly revenue trends
- Seller rating and performance

The goal is to surface **actionable business insights** using pure SQL — demonstrating JOIN operations, aggregations, date functions, and the HAVING clause.

---

## 📁 Dataset

| Property | Details |
|----------|---------|
| **Source** | [Kaggle — Olist Brazilian E-Commerce](https://kaggle.com/datasets/olistbr/brazilian-ecommerce) |
| **Orders** | 100,000+ transactions |
| **Period** | September 2016 – October 2018 |
| **Tables** | 9 CSV files |
| **Currency** | Brazilian Real (BRL) |

---

## 🛠 Tools Used

| Tool | Purpose |
|------|---------|
| **DBeaver** | SQL editor and database management |
| **SQLite** | Database engine |
| **SQL** | Data querying and analysis |

---

## 🗂 Database Schema

The dataset contains 9 related tables:

```
olist_orders_dataset          — Core order records
olist_customers_dataset       — Customer information
olist_order_items_dataset     — Items within each order
olist_products_dataset        — Product details
olist_sellers_dataset         — Seller information
olist_order_payments_dataset  — Payment records
olist_order_reviews_dataset   — Customer reviews
olist_geolocation_dataset     — Location coordinates
product_category_name_translation — Portuguese to English category names
```

---

## ❓ Business Questions & Findings

### 1. Which product categories generate the most revenue?

| Category | Total Revenue (BRL) | Total Orders |
|----------|-------------------|-------------|
| health_beauty | 1,258,681 | 9,670 |
| watches_gifts | 1,205,006 | 5,991 |
| bed_bath_table | 1,036,989 | 11,115 |
| sports_leisure | 988,049 | 8,641 |
| computers_accessories | 911,954 | 7,827 |

**Insight:** Health & Beauty leads in revenue. Watches & Gifts has fewer orders but high revenue — indicating premium pricing. Bed, Bath & Table has the highest order volume.

---

### 2. Who are the top 10 customers by spend?

- Top customer from **Rio de Janeiro** spent BRL 13,440 across 8 orders
- Most high-value customers are from **SP (São Paulo)** and **RJ (Rio de Janeiro)**
- Some top spenders made only **1 order** — suggesting single high-value purchases

**Insight:** High-value customers are concentrated in Brazil's wealthiest states. A VIP loyalty programme targeting these customers could significantly boost retention.

---

### 3. Which states generate the most orders and revenue?

| State | Total Orders | Total Revenue (BRL) |
|-------|-------------|-------------------|
| SP (São Paulo) | 47,449 | 5,202,955 |
| RJ (Rio de Janeiro) | 14,579 | 1,824,093 |
| MG (Minas Gerais) | 13,129 | 1,585,308 |
| RS | 6,235 | 750,304 |
| PR | 5,740 | 683,084 |

**Insight:** São Paulo alone accounts for more than 3x the orders of the next state. The top 3 states (SP, RJ, MG) drive the majority of all revenue.

---

### 4. Which states get the fastest deliveries?

- **São Paulo (SP)** gets the fastest deliveries — most sellers are based there
- States further from SP experience significantly longer delivery times
- **Rio de Janeiro** takes longer than expected despite being a major market — a logistics gap

**Insight:** Delivery speed strongly correlates with proximity to São Paulo. Expanding fulfilment centres to RJ and MG could improve satisfaction in the top revenue states.

---

### 5. What payment methods do customers prefer?

| Payment Type | Total Orders | Total Value (BRL) | Avg Payment |
|-------------|-------------|------------------|-------------|
| credit_card | 76,795 | 12,542,084 | 163.32 |
| boleto | 19,784 | 2,869,361 | 145.03 |
| voucher | 5,775 | 379,437 | 65.70 |
| debit_card | 1,529 | 217,990 | 142.57 |

**Insight:** Credit card dominates at 73% of all orders. Boleto (Brazilian bank slip) is strong among customers without credit cards. Voucher users spend significantly less per order.

---

### 6. Is the business growing month over month?

- Business started with just **6 orders in September 2016**
- Grew to **4,910+ orders per month by August 2017** in under a year
- Revenue grew from **BRL 267 to BRL 573,000+** monthly — explosive growth
- 24 months of data showing consistent upward trend

**Insight:** Olist demonstrated exceptional growth velocity. The business scaled from near-zero to a large operation within 12 months.

---

### 7. Which sellers have the best ratings and revenue?

- Top rated sellers score **4.57–4.65 out of 5**
- **São Paulo (SP)** dominates the top sellers list
- One **Teresópolis (RJ)** seller generates BRL 43,016 with just 50 reviews — high-value, low-volume premium seller
- High ratings generally correlate with consistent revenue

**Insight:** Top performing sellers are mostly in SP, reinforcing its dominance. Sellers with high ratings and low volume represent growth opportunities.

---

## 💡 Key Insights

| # | Finding | Implication |
|---|---------|-------------|
| 1 | Health & Beauty leads revenue at BRL 1.26M | Priority category for inventory and marketing |
| 2 | SP generates 3x more orders than any other state | Focus logistics and marketing on São Paulo |
| 3 | Credit card used in 73% of transactions | Optimise credit card checkout experience |
| 4 | Business grew from 6 → 4,910 orders/month in 12 months | Strong product-market fit confirmed |
| 5 | RJ gets slower deliveries despite being 2nd biggest market | Logistics gap in Rio de Janeiro |
| 6 | Top customer spent BRL 13,440 across 8 orders | High-value customers worth a retention programme |
| 7 | Watches & Gifts has fewer orders but high revenue | Premium category worth targeted promotions |

---

## ✅ Recommendations

1. **Category focus** — Double down on Health & Beauty and Watches & Gifts inventory — highest revenue per order.
2. **Logistics investment** — Open a fulfilment centre in Rio de Janeiro to reduce delivery times in the 2nd biggest market.
3. **Customer retention** — Build a VIP programme for top spenders (BRL 5,000+) in SP and RJ — they drive outsized revenue.
4. **Payment optimisation** — Make credit card checkout as frictionless as possible — it drives 73% of revenue.
5. **Seller development** — Identify high-rated, low-volume sellers and help them scale — they represent untapped revenue.
6. **Geographic expansion** — States like BA, GO, and DF show growing demand but low penetration — expansion opportunity.

---

## ▶️ How to Run

```bash
# 1. Download the dataset
# Go to: kaggle.com/datasets/olistbr/brazilian-ecommerce
# Download and unzip the 9 CSV files

# 2. Set up DBeaver + SQLite
# Download DBeaver: dbeaver.io
# Create a new SQLite database called ecommerce.db
# Import all 9 CSV files as tables

# 3. Run the queries
# Open ecommerce_analysis.sql in DBeaver
# Run each query with Cmd + Enter (Mac) or Ctrl + Enter (Windows)
```

---

## 👤 Author

**BoluZeus**  
Data Analyst | [GitHub Profile](https://github.com/BoluZeus) | [Portfolio](https://boluzeus.github.io/BoluObisesan.github.io/)

---

*This project was built as part of a data analytics portfolio to demonstrate SQL querying skills using real-world e-commerce data.*
