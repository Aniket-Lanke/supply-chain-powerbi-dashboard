// Dim_Product — Unique product catalog by Product Card Id
let
    Source = stg_DataCo_Raw,
    SelectedCols = Table.SelectColumns(
        Source,
        {"Product Card Id", "Product Name", "Category Id", "Category Name", "Department Id", "Department Name", "Product Price"}
    ),
    RemovedDupes = Table.Distinct(SelectedCols, {"Product Card Id"}),
    Sorted = Table.Sort(RemovedDupes, {{"Product Card Id", Order.Ascending}})
in
    Sorted
