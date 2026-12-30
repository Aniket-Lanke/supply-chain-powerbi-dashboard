// stg_DataCo_Raw — Staging query (Load disabled in Power BI)
// Uses Windows-1252 encoding for DataCoSupplyChainDataset.csv accented names
let
    Source = Csv.Document(
        File.Contents(p_SourceFilePath),
        [Delimiter = ",", Columns = 53, Encoding = 1252, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Type", type text},
            {"Days for shipping (real)", Int64.Type},
            {"Days for shipment (scheduled)", Int64.Type},
            {"Benefit per order", type number},
            {"Sales per customer", type number},
            {"Delivery Status", type text},
            {"Late_delivery_risk", Int64.Type},
            {"Category Id", Int64.Type},
            {"Category Name", type text},
            {"Customer City", type text},
            {"Customer Country", type text},
            {"Customer Fname", type text},
            {"Customer Id", Int64.Type},
            {"Customer Lname", type text},
            {"Customer Segment", type text},
            {"Customer State", type text},
            {"Customer Zipcode", type text},
            {"Department Id", Int64.Type},
            {"Department Name", type text},
            {"Latitude", type number},
            {"Longitude", type number},
            {"Market", type text},
            {"Order City", type text},
            {"Order Country", type text},
            {"Order Customer Id", Int64.Type},
            {"order date (DateOrders)", type datetime},
            {"Order Id", Int64.Type},
            {"Order Item Cardprod Id", Int64.Type},
            {"Order Item Discount", type number},
            {"Order Item Discount Rate", type number},
            {"Order Item Id", Int64.Type},
            {"Order Item Product Price", type number},
            {"Order Item Profit Ratio", type number},
            {"Order Item Quantity", Int64.Type},
            {"Sales", type number},
            {"Order Item Total", type number},
            {"Order Profit Per Order", type number},
            {"Order Region", type text},
            {"Order State", type text},
            {"Order Status", type text},
            {"Order Zipcode", type text},
            {"Product Card Id", Int64.Type},
            {"Product Category Id", Int64.Type},
            {"Product Name", type text},
            {"Product Price", type number},
            {"Product Status", Int64.Type},
            {"shipping date (DateOrders)", type datetime},
            {"Shipping Mode", type text}
        },
        "en-US"
    ),
    // Strip unused/PII columns (Customer Email, Password, Street, Product Description, Product Image)
    RemovedSensitive = Table.RemoveColumns(
        ChangedTypes,
        {"Customer Email", "Customer Password", "Customer Street", "Product Description", "Product Image"},
        MissingField.Ignore
    ),
    AddedDatesAndKeys = Table.AddColumn(RemovedSensitive, "OrderDate", each DateTime.Date([#"order date (DateOrders)"]), type date),
    AddedShipDate = Table.AddColumn(AddedDatesAndKeys, "ShippingDate", each DateTime.Date([#"shipping date (DateOrders)"]), type date),
    AddedLocationKey = Table.AddColumn(
        AddedShipDate,
        "LocationKey",
        each Text.Combine({
            if [Market] = null then "Unknown" else Text.Trim([Market]),
            if [Order Region] = null then "Unknown" else Text.Trim([Order Region]),
            if [Order Country] = null then "Unknown" else Text.Trim([Order Country]),
            if [Order State] = null then "Unknown" else Text.Trim([Order State]),
            if [Order City] = null then "Unknown" else Text.Trim([Order City])
        }, "|"),
        type text
    ),
    CleanedText = Table.TransformColumns(
        AddedLocationKey,
        {
            {"Customer Country", each Text.Replace(_, "EE. UU.", "United States"), type text},
            {"Delivery Status", Text.Trim, type text},
            {"Shipping Mode", Text.Trim, type text},
            {"Order Status", Text.Trim, type text}
        }
    )
in
    CleanedText
