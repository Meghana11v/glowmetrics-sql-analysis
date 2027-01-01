# Sephora Beauty Retail & Customer Analytics (SQL)

An end-to-end retail data analytics case study built in **MySQL 8.0+** (MySQL Workbench), analyzing customer retention, inventory stockouts, promotional elasticity, brand performance, and product satisfaction across a Sephora-modeled omnichannel retail database.

> **Disclaimer:** Independent portfolio project. Product catalog attributes (`brands`, `products`) are sourced from public Sephora retail data on Kaggle, while customer, order, promotional, and review records are synthetically generated to simulate real-world retail edge cases.

---

## Database Architecture (`sephora_retail`)

The normalized relational schema consists of 6 tables:
- **`brands`** — Prestige brands and private label (`SEPHORA COLLECTION`)
- **`products`** — SKUs, categories, regular vs. sale pricing, stock status, ratings, and exclusivity flags
- **`customers`** — Customer profiles and **Beauty Insider** loyalty tiers (`Insider`, `VIB`, `Rouge`)
- **`orders`** — Order dates, statuses (`Completed`, `Cancelled`, `Returned`), and promo codes
- **`order_items`** — Line-item quantities and historical unit prices
- **`reviews`** — Customer product ratings and recommendation flags

---

## Repository Structure

```text
sephora-beauty-retail-analytics/
├── README.md
└── SQL/
    ├── 01_setup.sql                 # Phase 1: Initial single-table setup
    ├── 02_basic_filtering.sql       # Phase 1: Foundational WHERE, NULL, IN, BETWEEN queries (Q1–Q10)
    ├── 03a_kaggle_staging.sql       # Phase 2: Staging table & CSV import for Kaggle product_info.csv
    ├── 03_retail_schema.sql         # Phase 2: 6-table relational schema & seed data
    ├── 04_customer_behavior.sql     # Area 1: Repeat purchases & Beauty Insider tier retention
    ├── 05_inventory_stock.sql       # Area 2: Stockout rates & revenue leakage
    ├── 06_discounts_promos.sql      # Area 3: Promo code elasticity & full-price retention
    ├── 07_brand_performance.sql     # Area 4: Prestige vs. private-label revenue & return rates
    └── 08_product_satisfaction.sql  # Area 5: Ratings, loves count, and sales correlations
```

---

## How to Run
1. Run `SQL/03a_kaggle_staging.sql` (update the local path to Kaggle's `product_info.csv`) to load the raw catalog staging table.
2. Run `SQL/03_retail_schema.sql` to build and populate the 6 normalized tables in `sephora_retail`.
3. Run the analytical query scripts (`04` through `08`) in order.

---

## Project Roadmap & Progress

- [x] **Phase 1 — SQL Filtering Foundations:** Single-table schema setup and 10 filtering queries (`WHERE`, `IS NULL`, `AND`/`OR`, `IN`, `BETWEEN`)
- [x] **Phase 2 — Relational Schema & Data Pipeline:** Kaggle catalog staging (`8,494` raw rows) normalized into a 6-table relational schema (`12` brands, `940` products) with real-world edge cases
- [ ] **Area 1 — Customer Purchase Behavior:** Repeat order rate, days between orders (`LAG`), and Beauty Insider tier segmentation
- [ ] **Area 2 — Inventory & Stock Analysis:** Category stockout rates and estimated lost revenue
- [ ] **Area 3 — Discount & Promotional Analysis:** Tiered discount impact (`ROUGE20`, `VIB15`, `INSIDER10`) vs. full-price orders
- [ ] **Area 4 — Brand Performance Analysis:** Top brands by net revenue, repeat rate, and return rate
- [ ] **Area 5 — Product & Customer Satisfaction:** Rating vs. sales volume correlation and exclusive SKU performance
- [ ] **Phase 3 — Power BI Dashboard:** Interactive executive dashboard connected to MySQL outputs
