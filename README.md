![Supply Chain & Operations Analytics Banner](backgrounds/cover_banner.jpg)

# Supply Chain & Operations Analytics — Power BI Dashboard Project

An executive-ready, **Clean Light Corporate (Blue / Teal)** Power BI dashboard package engineered around Kaggle's **DataCo SMART Supply Chain for Big Data Analysis** dataset (180,519 order items, 53 columns, ~65,752 distinct orders).

---

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](screenshots/01_executive_overview.jpg)

### 2. Logistics & Shipping Performance
![Logistics & Shipping](screenshots/02_logistics_shipping.png)

### 3. Products, Categories & Profitability
![Products & Profitability](screenshots/03_products_profitability.jpg)

### 4. Risk, Exceptions & Customer Intelligence
![Risk & Customers](screenshots/04_risk_customers.png)

---

## What's Included

| Deliverable | Path | Purpose |
|---|---|---|
| **Interactive HTML Prototype** | [`preview/index.html`](preview/index.html) | Open in any browser (works 100% offline!) to explore all 4 pages with live slicers |
| **Power BI Project (`.pbip`)** | [`pbip/SupplyChainDashboard.pbip`](pbip/SupplyChainDashboard.pbip) | Modern PBIR + TMDL project with Star Schema, 24+ pre-loaded DAX measures, 4 pages & custom theme |
| **Custom Power BI Theme JSON** | [`theme/SupplyChain_LightCorporate.json`](theme/SupplyChain_LightCorporate.json) | Importable theme (`View -> Themes -> Browse for themes`) with Blue/Teal corporate styling |
| **Custom Canvas Backgrounds** | [`backgrounds/`](backgrounds/) | 4 pixel-exact `1280×720` rounded-card UI frames (`bg_01`–`bg_04`) + portfolio `cover_banner.jpg` |
| **Power Query (M) Scripts** | [`scripts/power_query/`](scripts/power_query/) | Modular star-schema ETL with `Encoding = 1252` fix & PII stripping |
| **DAX Measures & Calendar** | [`scripts/dax/`](scripts/dax/) | Full `Dim_Date.dax` + 35+ organized measures in `Measures_Complete.dax` |
| **Dataset Guide & Sample CSV** | [`data/`](data/) | Kaggle instructions + 200-row `DataCo_Sample_Template.csv` so `.pbip` refreshes out of the box |

---

## 1. Dataset Setup (5 Minutes)

1. Download **DataCo SMART Supply Chain for Big Data Analysis** by `shashwatwork` from Kaggle:  
   `https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis`
2. Extract `DataCoSupplyChainDataset.csv` (~95 MB) into `data/`.
3. **Already included:** `data/DataCo_Sample_Template.csv` (200 rows, exact 53 columns) so you can open and test the `.pbip` project right away before downloading from Kaggle!
4. When ready to switch to the full 180,519-row file:
   - Open Power BI Desktop → **Transform data → Edit parameters**
   - Update `p_SourceFilePath` to point to `data\DataCoSupplyChainDataset.csv`
   - Click **Close & Apply**

> **Encoding Tip:** The Kaggle CSV uses **Windows-1252** (`Encoding=1252`), not UTF-8, due to accented city/country names. This is already pre-configured in `stg_DataCo_Raw.m` and `expressions.tmdl`.

---

## 2. Opening the `.pbip` Project in Power BI Desktop

1. Enable PBIP preview features if needed: **File → Options and settings → Options → Preview features** → check:
   - *Power BI Project (.pbip) save option*
   - *Store semantic model using TMDL format*
   - *Store reports using enhanced metadata format (PBIR)*
2. Restart Power BI Desktop and double-click `pbip/SupplyChainDashboard.pbip`.
3. Click **Refresh** on the Home ribbon to load `DataCo_Sample_Template.csv` (or swap `p_SourceFilePath` to your full Kaggle file).
4. On each of the 4 pages, apply the matching background image:
   - Select the page → **Format page → Canvas background → Image → Browse** → pick `bg_01` through `bg_04`
   - Set **Image fit = Fit** and **Transparency = 0%**.
5. Because our theme sets visual backgrounds & borders to **Off**, every chart you drop onto a white card frame blends seamlessly!

---

## 3. Star Schema Data Model

```
           Dim_Date (Date)
                 │ 1:*
Dim_Customer ── Fact_Orders ── Dim_Product
(Customer Id)    (Order Item)   (Product Card Id)
                 │    │
    Dim_Location ┘    └ Dim_Shipping
    (LocationKey)       (Shipping Mode)
```
Plus a dedicated **`_Measures`** table organized into 6 display folders:
1. Sales & Profitability
2. Orders & Volume
3. Delivery & SLA
4. Risk & Exceptions
5. Time Intelligence
6. Dynamic Formatting

---

## 4. Exact Pixel Placement Blueprint (`1280 × 720`)

Every card in `backgrounds/bg_01`–`bg_04.png` aligns to these exact **Format → General → Properties** coordinates:

### Common Frame (All 4 Pages)
| Element | X | Y | Width | Height | Notes |
|---|---|---|---|---|---|
| Header Title Card | 96 | 20 | 560 | 54 | Title + Subtitle (`[Selected Filter Subtitle]`) |
| Slicers (4 Dropdowns) | 670–1254 | 22 | 136 each | 50 | Year, Market, Shipping Mode, Segment |
| Left Nav Buttons (4 transparent) | 12 | 120, 180, 240, 300 | 44 | 42 | Page Navigation actions over rail icons |

### Page 1 — Executive Overview (`bg_01_executive_overview.png`)
- **KPI Row (Y=96, H=96, W=223):** X = `84`, `323`, `562`, `801`, `1040`
  - `[Total Net Sales]` · `[Total Profit]` · `[Total Orders]` · `[On-Time Delivery Rate %]` · `[Late Delivery Rate %]`
- **Row 2 (Y=208, H=252):**
  - Combo Trend Chart: `X=84, W=726` — `Dim_Date[Year-Month]` + `[Total Net Sales]`, `[Total Profit]`, line `[On-Time Delivery Rate %]`
  - Delivery Status Donut: `X=826, W=438` — `Fact_Orders[Delivery Status]` + `[Total Order Items]`
- **Row 3 (Y=476, H=228):**
  - Shipping Mode Bar: `X=84, W=440` — `Dim_Shipping[Shipping Mode]` + `[Late Delivery Rate %]`
  - Market Revenue Bar: `X=540, W=392` — `Dim_Location[Market]` + `[Total Net Sales]`
  - Order Status Bar: `X=948, W=316` — `Fact_Orders[Order Status]` + `[Total Orders]`

### Page 2 — Logistics & Shipping (`bg_02_logistics_shipping.png`)
- **KPI Row (Y=96, H=96, W=283):** X = `84`, `383`, `682`, `981`
- **Map:** `X=84, Y=208, W=650, H=256` (Azure Map using `Latitude`/`Longitude`, Bubble Size = `[Total Orders]`, Color = `[Late Rate Color]`)
- **Scheduled vs Actual:** `X=750, Y=208, W=514, H=256` (Clustered Bar by `Shipping Mode`)
- **Market × Mode Matrix:** `X=84, Y=480, W=610, H=224` (Conditional heat color rules on `[Late Delivery Rate %]`)
- **Delay Histogram:** `X=710, Y=480, W=554, H=224` (Column chart by `Fact_Orders[Delay Bucket]`)

### Page 3 — Products & Profitability (`bg_03_products_profitability.png`)
- **KPI Row (Y=96, H=96, W=283):** X = `84`, `383`, `682`, `981`
- **Category Scatter:** `X=84, Y=208, W=646, H=252` (`[Total Gross Sales]` vs `[Profit Margin %]`, Size = `[Total Orders]`)
- **Top Categories Bar:** `X=746, Y=208, W=518, H=252` (`[Total Profit]` by `Category Name`)
- **Product Scorecard Table:** `X=84, Y=476, W=1180, H=228`

### Page 4 — Risk & Customers (`bg_04_risk_customers.png`)
- **KPI Row (Y=96, H=96, W=283):** X = `84`, `383`, `682`, `981`
- **Segment Donut:** `X=84, Y=208, W=500, H=248` (`Dim_Customer[Customer Segment]` + `[Total Net Sales]`)
- **Payment Risk Bar:** `X=600, Y=208, W=664, H=248` (`[Fraud Rate %]` & `[Cancellation Rate %]` by `Payment Type`)
- **High-Risk Orders Table:** `X=84, Y=472, W=1180, H=232` (Enable drill-through from other pages!)

---

## 5. Regenerating Backgrounds or Sample CSV
If you want to tweak colors, card radii, or sample row counts:
```powershell
powershell -ExecutionPolicy Bypass -File scripts/generate_backgrounds.ps1
powershell -ExecutionPolicy Bypass -File scripts/generate_sample_csv.ps1
```
