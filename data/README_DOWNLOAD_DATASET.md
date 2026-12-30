# Download Guide — DataCo SMART Supply Chain Dataset

This project is engineered around the real **DataCo SMART Supply Chain for Big Data Analysis** dataset on Kaggle (180,519 order-item rows, 53 columns, ~65,752 distinct orders).

## Primary Dataset (Recommended)
- **Name:** DataCo SMART Supply Chain for Big Data Analysis (by `shashwatwork`)
- **Direct Kaggle Search:** `https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis`
- **File to Download:** `DataCoSupplyChainDataset.csv` (~95 MB)
- **Bonus Files in Archive:** `DescriptionDataCoSupplyChain.csv` (data dictionary), `tokenized_access_logs.csv` (optional web logs)

### Quick Setup
1. Sign in to Kaggle and download the archive from the link above.
2. Extract `DataCoSupplyChainDataset.csv` into this `data/` folder:
   ```
   supply-chain-powerbi-dashboard/data/DataCoSupplyChainDataset.csv
   ```
3. **Important Encoding Note:** `DataCoSupplyChainDataset.csv` is encoded in **Windows-1252 (ANSI)**, not UTF-8, because of accented city/country names. All Power Query scripts in `scripts/power_query/` and the `.pbip` model already set `Encoding=1252` automatically.
4. **Testing Without Kaggle First:** We included a realistic 200-row sample (`data/DataCo_Sample_Template.csv`) with the exact same 53 column headers so you can test the Power BI project, relationships, and DAX immediately! Once you download the full Kaggle file, just update the `p_SourceFilePath` parameter in Power Query (`Transform Data -> Edit Parameters`).

## Alternative Public Datasets (Optional Extensions)
| Dataset | Best For | Why Consider It |
|---|---|---|
| **Supply Chain Datasets (End-to-End Multi-Table)** | Procurement & Supplier OTIF | Pre-split into Product, Supplier, Customer, Sales Orders, and Procurement Orders tables. |
| **Logistics and Supply Chain Dataset** | Fleet, IoT & Urban Warehousing | Adds GPS/transit telemetry across trucks, rail, and drones. |
