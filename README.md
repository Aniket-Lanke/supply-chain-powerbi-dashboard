![Supply Chain & Operations Analytics Banner](backgrounds/cover_banner.jpg)

# Supply Chain & Operations Analytics — Power BI Dashboard

A clean, modern **4-page Power BI dashboard** built on the **DataCo SMART Supply Chain** dataset (Kaggle) to track sales, profit, delivery delays, shipping SLA performance, and fraud risk across global markets.

---

## Dashboard Screenshots

### 1. Executive Overview
![Executive Overview](screenshots/01_executive_overview.jpg)

### 2. Logistics & Shipping Performance
![Logistics & Shipping](screenshots/02_logistics_shipping.png)

### 3. Products, Categories & Profitability
![Products & Profitability](screenshots/03_products_profitability.jpg)

### 4. Risk, Exceptions & Customer Intelligence
![Risk & Customers](screenshots/04_risk_customers.png)

---

## What Each Page Shows

- **Executive Overview** — Net Sales, Profit, Total Orders, On-Time & Late Delivery KPIs, monthly trend combo chart, delivery status mix, shipping mode late rates, market sales, and order status breakdown.
- **Logistics & Shipping** — Actual vs. scheduled shipping days, shipping variance, late order count, late delivery risk by country, scheduled vs. actual bar chart, Market × Shipping Mode heatmap matrix, and delay buckets.
- **Products & Profitability** — Profit margin, average discount rate, units sold, loss-making items, sales vs. margin scatter quadrant, top categories by profit, and a category performance scorecard table.
- **Risk & Customers** — Unique customers, average order value (AOV), suspected fraud orders, cancellation rate, revenue by customer segment, fraud vs. cancellation by payment type, and a filtered high-risk orders table.

---

## Key Features

- **Clean Light Corporate Theme** (white cards, soft shadows, navy/blue/teal palette)
- **Synced Slicers** across all pages (`Year`, `Market`, `Shipping Mode`, `Customer Segment`)
- **Clickable Left Sidebar Navigation** between all 4 pages
- **Star Schema Data Model** (`Fact_Orders`, `Dim_Date`, `Dim_Customer`, `Dim_Product`, `Dim_Location`, `Dim_Shipping`, `_Measures`)
- **Dynamic DAX Formatting** (automatic Red/Amber/Green risk colors)
- **Interactive Offline HTML Preview** (`preview/index.html`)

---

## Project Structure

```text
supply-chain-powerbi-dashboard/
├── backgrounds/        # Custom 1280x720 card backgrounds & cover banner
├── data/               # 200-row sample CSV + Kaggle download guide
├── pbip/               # Power BI Project (.pbip / PBIR / TMDL)
├── preview/            # Interactive HTML prototype (works offline)
├── screenshots/        # Finished Power BI dashboard screenshots
├── scripts/
│   ├── dax/            # Calendar table & DAX measures
│   └── power_query/    # Power Query (M) ETL scripts
└── theme/              # Custom Power BI Theme JSON
```

---

## How to Open & Use

1. **Clone or download** this repository.
2. **Open in Power BI Desktop:** double-click `pbip/SupplyChainDashboard.pbip` (it loads immediately with the included 200-row sample CSV).
3. **Optional — Use the full 180,519-row Kaggle dataset:**
   - Download `DataCoSupplyChainDataset.csv` from [Kaggle — DataCo SMART Supply Chain](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) and save it inside `data/`.
   - In Power BI Desktop, go to **Home → Transform data → Edit parameters**.
   - Update `p_SourceFilePath` to point to `data/DataCoSupplyChainDataset.csv`, click **OK → Close & Apply**.
4. **Quick browser preview:** open `preview/index.html` directly in any browser.

---

## Tools & Technologies

- **Power BI Desktop** (PBIP, PBIR, TMDL)
- **DAX** (measures, time intelligence, dynamic colors)
- **Power Query (M)** (cleaning, Windows-1252 encoding, star schema modeling)
- **HTML / CSS / JavaScript** (offline interactive prototype)

---

## Author

**Aniket Lanke**  
GitHub: [@Aniket-Lanke](https://github.com/Aniket-Lanke)
