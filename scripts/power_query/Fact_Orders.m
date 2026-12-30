// Fact_Orders — Grain: One row per Order Item Id
let
    Source = stg_DataCo_Raw,
    SelectedCols = Table.SelectColumns(
        Source,
        {
            "Order Item Id",
            "Order Id",
            "OrderDate",
            "ShippingDate",
            "Customer Id",
            "Product Card Id",
            "LocationKey",
            "Shipping Mode",
            "Type",
            "Order Status",
            "Delivery Status",
            "Late_delivery_risk",
            "Days for shipping (real)",
            "Days for shipment (scheduled)",
            "Order Item Quantity",
            "Order Item Product Price",
            "Order Item Discount",
            "Order Item Discount Rate",
            "Sales",
            "Order Item Total",
            "Order Profit Per Order",
            "Order Item Profit Ratio"
        }
    ),
    RenamedCols = Table.RenameColumns(
        SelectedCols,
        {
            {"Type", "Payment Type"},
            {"Late_delivery_risk", "Late Delivery Flag"},
            {"Days for shipping (real)", "Actual Shipping Days"},
            {"Days for shipment (scheduled)", "Scheduled Shipping Days"},
            {"Order Item Quantity", "Quantity"},
            {"Order Item Product Price", "Unit Price"},
            {"Order Item Discount", "Discount Amount"},
            {"Order Item Discount Rate", "Discount Rate"},
            {"Sales", "Gross Sales"},
            {"Order Item Total", "Net Sales"},
            {"Order Profit Per Order", "Order Profit"},
            {"Order Item Profit Ratio", "Profit Ratio"}
        }
    ),
    AddedShippingVariance = Table.AddColumn(
        RenamedCols,
        "Shipping Variance Days",
        each [Actual Shipping Days] - [Scheduled Shipping Days],
        Int64.Type
    ),
    AddedDelayBucket = Table.AddColumn(
        AddedShippingVariance,
        "Delay Bucket",
        each if [Order Status] = "CANCELED" or [Order Status] = "SUSPECTED_FRAUD" then "Exception"
             else if [Shipping Variance Days] < 0 then "Early"
             else if [Shipping Variance Days] = 0 then "On Time"
             else if [Shipping Variance Days] <= 2 then "1-2 Days Late"
             else "3+ Days Late",
        type text
    ),
    AddedIsFraud = Table.AddColumn(
        AddedDelayBucket,
        "Suspected Fraud Flag",
        each if [Order Status] = "SUSPECTED_FRAUD" then 1 else 0,
        Int64.Type
    ),
    AddedIsCanceled = Table.AddColumn(
        AddedIsFraud,
        "Canceled Flag",
        each if [Order Status] = "CANCELED" then 1 else 0,
        Int64.Type
    )
in
    AddedIsCanceled
