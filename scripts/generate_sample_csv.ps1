# Generates a realistic 200-row Windows-1252 CSV matching the exact 53 columns
# of Kaggle's DataCoSupplyChainDataset.csv so the .pbip model loads instantly.

$outPath = "C:\Users\Aniket\.gemini\antigravity\scratch\supply-chain-powerbi-dashboard\data\DataCo_Sample_Template.csv"
$rng = New-Object System.Random(2026)

$headers = @(
    "Type","Days for shipping (real)","Days for shipment (scheduled)","Benefit per order",
    "Sales per customer","Delivery Status","Late_delivery_risk","Category Id","Category Name",
    "Customer City","Customer Country","Customer Email","Customer Fname","Customer Id",
    "Customer Lname","Customer Password","Customer Segment","Customer State","Customer Street",
    "Customer Zipcode","Department Id","Department Name","Latitude","Longitude","Market",
    "Order City","Order Country","Order Customer Id","order date (DateOrders)","Order Id",
    "Order Item Cardprod Id","Order Item Discount","Order Item Discount Rate","Order Item Id",
    "Order Item Product Price","Order Item Profit Ratio","Order Item Quantity","Sales",
    "Order Item Total","Order Profit Per Order","Order Region","Order State","Order Status",
    "Order Zipcode","Product Card Id","Product Category Id","Product Description","Product Image",
    "Product Name","Product Price","Product Status","shipping date (DateOrders)","Shipping Mode"
)

$payTypes = @("DEBIT","TRANSFER","PAYMENT","CASH")
$segments = @("Consumer","Corporate","Home Office")
$shipModes = @(
    @{ Mode="Standard Class"; Sched=4; RealMin=2; RealMax=6 },
    @{ Mode="Second Class";   Sched=2; RealMin=2; RealMax=6 },
    @{ Mode="First Class";    Sched=1; RealMin=2; RealMax=2 },
    @{ Mode="Same Day";       Sched=0; RealMin=0; RealMax=1 }
)
$catalog = @(
    @{ CatId=48; Cat="Water Sports";     DeptId=7; Dept="Fan Shop";    ProdId=1073; Name="Pelican Sunstream 100 Kayak";     Price=199.99 },
    @{ CatId=45; Cat="Fishing";          DeptId=7; Dept="Fan Shop";    ProdId=1004; Name="Field & Stream Sportsman Safe";   Price=399.98 },
    @{ CatId=43; Cat="Camping & Hiking"; DeptId=7; Dept="Fan Shop";    ProdId=957;  Name="Diamondback Women's Bike";        Price=299.98 },
    @{ CatId=17; Cat="Cleats";           DeptId=4; Dept="Apparel";     ProdId=365;  Name="Perfect Fitness Rip Deck";        Price=59.99  },
    @{ CatId=18; Cat="Men's Footwear";   DeptId=4; Dept="Apparel";     ProdId=403;  Name="Nike Men's CJ Elite 2 TD Cleat";  Price=129.99 },
    @{ CatId=24; Cat="Women's Apparel";  DeptId=5; Dept="Golf";        ProdId=502;  Name="Nike Men's Dri-FIT Golf Polo";    Price=50.00  },
    @{ CatId=9;  Cat="Cardio Equipment"; DeptId=3; Dept="Footwear";    ProdId=191;  Name="Nike Men's Free 5.0 Running";     Price=99.99  },
    @{ CatId=29; Cat="Shop By Sport";    DeptId=4; Dept="Apparel";     ProdId=627;  Name="Under Armour Girls' Spine Shoe";  Price=39.99  },
    @{ CatId=46; Cat="Indoor/Outdoor";   DeptId=7; Dept="Fan Shop";    ProdId=1014; Name="O'Brien Men's Neoprene Vest";     Price=49.98  },
    @{ CatId=13; Cat="Electronics";      DeptId=6; Dept="Outdoors";    ProdId=278;  Name="Under Armour Men's Compression";  Price=44.99  }
)
$locations = @(
    @{ Market="LATAM";        Region="Central America";  Country="Mexico";        State="Jalisco";       City="Guadalajara";   Lat=20.66;  Lon=-103.35 },
    @{ Market="LATAM";        Region="South America";    Country="Brazil";        State="Sao Paulo";     City="Sao Paulo";     Lat=-23.55; Lon=-46.63  },
    @{ Market="Europe";       Region="Western Europe";   Country="Germany";       State="Bayern";        City="Munich";        Lat=48.14;  Lon=11.58   },
    @{ Market="Europe";       Region="Western Europe";   Country="France";        State="Ile-de-France"; City="Paris";         Lat=48.86;  Lon=2.35    },
    @{ Market="Europe";       Region="Northern Europe";  Country="United Kingdom";State="England";       City="London";        Lat=51.51;  Lon=-0.13   },
    @{ Market="Pacific Asia"; Region="Southeast Asia";   Country="Indonesia";     State="Jakarta";       City="Jakarta";       Lat=-6.21;  Lon=106.85  },
    @{ Market="Pacific Asia"; Region="South Asia";       Country="India";         State="Maharashtra";   City="Mumbai";        Lat=19.08;  Lon=72.88   },
    @{ Market="Pacific Asia"; Region="Oceania";          Country="Australia";     State="NSW";           City="Sydney";        Lat=-33.87; Lon=151.21  },
    @{ Market="USCA";         Region="West of USA";      Country="United States"; State="California";    City="Los Angeles";   Lat=34.05;  Lon=-118.24 },
    @{ Market="USCA";         Region="East of USA";      Country="United States"; State="New York";      City="New York City"; Lat=40.71;  Lon=-74.01  },
    @{ Market="Africa";       Region="North Africa";     Country="Egypt";         State="Cairo";         City="Cairo";         Lat=30.04;  Lon=31.24   },
    @{ Market="Africa";       Region="Southern Africa";  Country="South Africa";  State="Gauteng";       City="Johannesburg";  Lat=-26.20; Lon=28.05   }
)
$fnames = @("Mary","James","Robert","Patricia","Michael","Linda","David","Barbara","William","Elizabeth","John","Jennifer")
$lnames = @("Smith","Johnson","Williams","Brown","Jones","Garcia","Miller","Davis","Rodriguez","Martinez")

function CsvEsc([string]$s) {
    if ($s.Contains(",") -or $s.Contains('"')) {
        return '"' + $s.Replace('"', '""') + '"'
    }
    return $s
}

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add(($headers | ForEach-Object { CsvEsc $_ }) -join ",")

$startDate = [datetime]::new(2015, 1, 1)
$itemId = 10001
$orderId = 50001

for ($i = 0; $i -lt 200; $i++) {
    if ($i -gt 0 -and ($rng.NextDouble() -gt 0.35)) { $orderId++ }
    $pay = $payTypes[$rng.Next($payTypes.Count)]
    $sm = $shipModes[$rng.Next($shipModes.Count)]
    $sched = $sm.Sched
    $real = $rng.Next($sm.RealMin, $sm.RealMax + 1)
    $cat = $catalog[$rng.Next($catalog.Count)]
    $loc = $locations[$rng.Next($locations.Count)]
    $seg = $segments[$rng.Next($segments.Count)]

    $orderDate = $startDate.AddDays($rng.Next(0, 1125)).AddHours($rng.Next(0, 24)).AddMinutes($rng.Next(0, 60))
    $shipDate = $orderDate.AddDays($real)

    $qty = $rng.Next(1, 6)
    $discRate = [math]::Round((@((0, 0.02, 0.04, 0.06, 0.09, 0.12, 0.15, 0.20))[$rng.Next(8)]), 2)
    $sales = [math]::Round($cat.Price * $qty, 2)
    $discAmt = [math]::Round($sales * $discRate, 2)
    $netSales = [math]::Round($sales - $discAmt, 2)
    # Profit ratio ranges -0.35 to +0.48 with positive bias
    $profitRatio = [math]::Round(($rng.NextDouble() * 0.65) - 0.18, 4)
    $profit = [math]::Round($netSales * $profitRatio, 2)

    $rStatus = $rng.NextDouble()
    if ($rStatus -lt 0.025) {
        $orderStatus = "SUSPECTED_FRAUD"
        $deliveryStatus = "Shipping canceled"
        $lateFlag = 0
    } elseif ($rStatus -lt 0.05) {
        $orderStatus = "CANCELED"
        $deliveryStatus = "Shipping canceled"
        $lateFlag = 0
    } else {
        $orderStatus = if ($pay -eq "DEBIT" -or $pay -eq "CASH") { "COMPLETE" } elseif ($pay -eq "PAYMENT") { "PENDING_PAYMENT" } else { "CLOSED" }
        if ($real -gt $sched) {
            $deliveryStatus = "Late delivery"
            $lateFlag = 1
        } elseif ($real -eq $sched) {
            $deliveryStatus = "Shipping on time"
            $lateFlag = 0
        } else {
            $deliveryStatus = "Advance shipping"
            $lateFlag = 0
        }
    }

    $custId = $rng.Next(1001, 1065)
    $fname = $fnames[$custId % $fnames.Count]
    $lname = $lnames[($custId * 3) % $lnames.Count]

    $row = @(
        $pay, $real, $sched, $profit, $netSales, $deliveryStatus, $lateFlag,
        $cat.CatId, $cat.Cat, $loc.City, $loc.Country, "XXXXXXXXX", $fname, $custId,
        $lname, "XXXXXXXXX", $seg, $loc.State, "123 Logistics Way", "90001",
        $cat.DeptId, $cat.Dept, $loc.Lat, $loc.Lon, $loc.Market,
        $loc.City, $loc.Country, $custId, $orderDate.ToString("M/d/yyyy HH:mm"), $orderId,
        $cat.ProdId, $discAmt, $discRate, $itemId, $cat.Price, $profitRatio, $qty, $sales,
        $netSales, $profit, $loc.Region, $loc.State, $orderStatus, "",
        $cat.ProdId, $cat.CatId, "", "http://images.acmesports.sports/item.jpg",
        $cat.Name, $cat.Price, 0, $shipDate.ToString("M/d/yyyy HH:mm"), $sm.Mode
    )
    $lines.Add(($row | ForEach-Object { CsvEsc ([string]$_) }) -join ",")
    $itemId++
}

$enc = [System.Text.Encoding]::GetEncoding(1252)
[System.IO.File]::WriteAllLines($outPath, $lines, $enc)
Write-Host "Generated $outPath with $($lines.Count - 1) sample rows."
