// Dim_Customer — Unique customers (PII fields removed)
let
    Source = stg_DataCo_Raw,
    SelectedCols = Table.SelectColumns(
        Source,
        {"Customer Id", "Customer Fname", "Customer Lname", "Customer Segment", "Customer City", "Customer State", "Customer Country", "Customer Zipcode"}
    ),
    RemovedDupes = Table.Distinct(SelectedCols, {"Customer Id"}),
    AddedFullName = Table.AddColumn(
        RemovedDupes,
        "Customer Name",
        each Text.Combine({
            if [Customer Fname] = null then "" else Text.Trim([Customer Fname]),
            if [Customer Lname] = null then "" else Text.Trim([Customer Lname])
        }, " "),
        type text
    ),
    RemovedSplitNames = Table.RemoveColumns(AddedFullName, {"Customer Fname", "Customer Lname"})
in
    RemovedSplitNames
