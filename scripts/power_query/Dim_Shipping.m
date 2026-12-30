// Dim_Shipping — Shipping mode dimension with SLA target days & display sort
let
    Source = Table.FromRows(
        {
            {"Same Day", 0, 1, "Express"},
            {"First Class", 1, 2, "Priority"},
            {"Second Class", 2, 3, "Expedited"},
            {"Standard Class", 4, 4, "Economy"}
        },
        type table [
            #"Shipping Mode" = text,
            #"SLA Target Days" = Int64.Type,
            #"Mode Rank" = Int64.Type,
            #"Service Tier" = text
        ]
    )
in
    Source
