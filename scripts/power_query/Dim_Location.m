// Dim_Location — Order destination hierarchy for geographic analysis
let
    Source = stg_DataCo_Raw,
    SelectedCols = Table.SelectColumns(
        Source,
        {"LocationKey", "Market", "Order Region", "Order Country", "Order State", "Order City", "Latitude", "Longitude"}
    ),
    RemovedDupes = Table.Distinct(SelectedCols, {"LocationKey"}),
    Renamed = Table.RenameColumns(
        RemovedDupes,
        {
            {"Order Region", "Region"},
            {"Order Country", "Country"},
            {"Order State", "State"},
            {"Order City", "City"}
        }
    )
in
    Renamed
