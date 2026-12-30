Add-Type -AssemblyName System.Drawing

$outDir = "C:\Users\Aniket\.gemini\antigravity\scratch\supply-chain-powerbi-dashboard\backgrounds"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

# Render at 2x (2560x1440) and downsample to 1280x720 for ultra-crisp anti-aliasing
$Scale = 2
$W = 1280 * $Scale
$H = 720 * $Scale

function New-RoundedRectPath {
    param([float]$x, [float]$y, [float]$w, [float]$h, [float]$r)
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    if ($d -gt $w) { $d = $w }
    if ($d -gt $h) { $d = $h }
    $path.AddArc($x, $y, $d, $d, 180, 90)
    $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $path.CloseFigure()
    return $path
}

function Draw-Card {
    param(
        $g, [float]$x, [float]$y, [float]$w, [float]$h,
        [float]$r = 12,
        [string]$accentHex = $null,
        [string]$accentPos = "none"
    )
    $sx = $x * $Scale; $sy = $y * $Scale; $sw = $w * $Scale; $sh = $h * $Scale; $sr = $r * $Scale

    # Soft layered ambient shadow
    $shadowOffsets = @(
        @{ dy = 6; alpha = 8;  spread = 4 },
        @{ dy = 4; alpha = 10; spread = 2 },
        @{ dy = 2; alpha = 12; spread = 0 }
    )
    foreach ($so in $shadowOffsets) {
        $sp = $so.spread * $Scale
        $dy = $so.dy * $Scale
        $shPath = New-RoundedRectPath ($sx - $sp) ($sy + $dy - $sp) ($sw + $sp*2) ($sh + $sp*2) ($sr + $sp)
        $shBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($so.alpha, 15, 42, 74))
        $g.FillPath($shBrush, $shPath)
        $shBrush.Dispose(); $shPath.Dispose()
    }

    # White surface
    $cardPath = New-RoundedRectPath $sx $sy $sw $sh $sr
    $cardBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#FFFFFF"))
    $g.FillPath($cardBrush, $cardPath)

    # Optional crisp accent stripe (KPI cards)
    if ($accentHex -and $accentPos -eq "top") {
        $g.SetClip($cardPath)
        $ab = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($accentHex))
        $g.FillRectangle($ab, $sx, $sy, $sw, 4 * $Scale)
        $ab.Dispose()
        $g.ResetClip()
    } elseif ($accentHex -and $accentPos -eq "left") {
        $g.SetClip($cardPath)
        $ab = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($accentHex))
        $g.FillRectangle($ab, $sx, $sy, 5 * $Scale, $sh)
        $ab.Dispose()
        $g.ResetClip()
    }

    # Subtle crisp border
    $borderPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(255, 226, 232, 240), [float](1 * $Scale))
    $g.DrawPath($borderPen, $cardPath)
    $borderPen.Dispose(); $cardBrush.Dispose(); $cardPath.Dispose()
}

function Draw-BaseFrame {
    param($g, [int]$activeNavIndex)

    # Canvas background gradient (#F4F7FA -> #EEF3F8)
    $rect = New-Object System.Drawing.Rectangle(0, 0, $W, $H)
    $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        $rect,
        [System.Drawing.ColorTranslator]::FromHtml("#F6F9FC"),
        [System.Drawing.ColorTranslator]::FromHtml("#EDF2F7"),
        45
    )
    $g.FillRectangle($bgBrush, $rect)
    $bgBrush.Dispose()

    # Subtle top-right decorative teal glow
    $glowPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    $glowPath.AddEllipse([int](980 * $Scale), [int](-140 * $Scale), [int](420 * $Scale), [int](320 * $Scale))
    $pgb = New-Object System.Drawing.Drawing2D.PathGradientBrush($glowPath)
    $pgb.CenterColor = [System.Drawing.Color]::FromArgb(20, 13, 148, 136)
    $pgb.SurroundColors = @([System.Drawing.Color]::FromArgb(0, 13, 148, 136))
    $g.FillPath($pgb, $glowPath)
    $pgb.Dispose(); $glowPath.Dispose()

    # Left Navigation Rail (deep navy #0F2A4A -> #143A66 gradient)
    $railRect = New-Object System.Drawing.Rectangle(0, 0, (68 * $Scale), $H)
    $railBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        $railRect,
        [System.Drawing.ColorTranslator]::FromHtml("#0F2A4A"),
        [System.Drawing.ColorTranslator]::FromHtml("#153A63"),
        90
    )
    $g.FillRectangle($railBrush, $railRect)
    $railBrush.Dispose()

    # Teal vertical highlight line along right edge of nav rail
    $edgeBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(140, 13, 148, 136))
    $g.FillRectangle($edgeBrush, (66 * $Scale), 0, (2 * $Scale), $H)
    $edgeBrush.Dispose()

    # Brand mark at top of rail (crisp cube/node logo icon)
    $logoPath = New-RoundedRectPath (16 * $Scale) (18 * $Scale) (36 * $Scale) (36 * $Scale) (10 * $Scale)
    $logoGrad = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.Rectangle((16*$Scale), (18*$Scale), (36*$Scale), (36*$Scale))),
        [System.Drawing.ColorTranslator]::FromHtml("#1E64B7"),
        [System.Drawing.ColorTranslator]::FromHtml("#0D9488"),
        45
    )
    $g.FillPath($logoGrad, $logoPath)
    $logoGrad.Dispose(); $logoPath.Dispose()

    # Geometric interlocking bars inside logo mark
    $whitePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::White, [float](2.2 * $Scale))
    $whitePen.StartCap = 'Round'; $whitePen.EndCap = 'Round'
    $g.DrawLine($whitePen, (26*$Scale), (42*$Scale), (26*$Scale), (34*$Scale))
    $g.DrawLine($whitePen, (34*$Scale), (42*$Scale), (34*$Scale), (27*$Scale))
    $g.DrawLine($whitePen, (42*$Scale), (42*$Scale), (42*$Scale), (31*$Scale))
    $whitePen.Dispose()

    # Active nav pill indicator (4 nav slots centered around y=120, 180, 240, 300)
    $navYs = @(120, 180, 240, 300)
    for ($i = 0; $i -lt 4; $i++) {
        $ny = $navYs[$i]
        if ($i -eq $activeNavIndex) {
            $pill = New-RoundedRectPath (12 * $Scale) ($ny * $Scale) (44 * $Scale) (42 * $Scale) (10 * $Scale)
            $pb = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(45, 56, 189, 248))
            $g.FillPath($pb, $pill)
            $pb.Dispose(); $pill.Dispose()

            $ind = New-RoundedRectPath 0 (($ny + 9) * $Scale) (4 * $Scale) (24 * $Scale) (2 * $Scale)
            $ib = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml("#38BDF8"))
            $g.FillPath($ib, $ind)
            $ib.Dispose(); $ind.Dispose()
        }
        # Subtle placeholder line icons (crisp white/slate)
        $iconCol = if ($i -eq $activeNavIndex) { [System.Drawing.Color]::White } else { [System.Drawing.Color]::FromArgb(145, 203, 213, 225) }
        $ip = New-Object System.Drawing.Pen ($iconCol, [float](1.9 * $Scale))
        $ip.StartCap = 'Round'; $ip.EndCap = 'Round'
        $cx = 34 * $Scale; $cy = ($ny + 21) * $Scale
        switch ($i) {
            0 { # Grid overview
                $g.DrawRectangle($ip, $cx - 8*$Scale, $cy - 8*$Scale, 6.5*$Scale, 6.5*$Scale)
                $g.DrawRectangle($ip, $cx + 1.5*$Scale, $cy - 8*$Scale, 6.5*$Scale, 6.5*$Scale)
                $g.DrawRectangle($ip, $cx - 8*$Scale, $cy + 1.5*$Scale, 6.5*$Scale, 6.5*$Scale)
                $g.DrawRectangle($ip, $cx + 1.5*$Scale, $cy + 1.5*$Scale, 6.5*$Scale, 6.5*$Scale)
            }
            1 { # Logistics truck/route
                $g.DrawRectangle($ip, $cx - 9*$Scale, $cy - 6*$Scale, 11*$Scale, 9*$Scale)
                $g.DrawLine($ip, $cx + 2*$Scale, $cy - 3*$Scale, $cx + 8*$Scale, $cy - 3*$Scale)
                $g.DrawLine($ip, $cx + 8*$Scale, $cy - 3*$Scale, $cx + 9*$Scale, $cy + 3*$Scale)
                $g.DrawEllipse($ip, $cx - 7*$Scale, $cy + 3.5*$Scale, 4*$Scale, 4*$Scale)
                $g.DrawEllipse($ip, $cx + 3*$Scale, $cy + 3.5*$Scale, 4*$Scale, 4*$Scale)
            }
            2 { # Bar chart profitability
                $g.DrawLine($ip, $cx - 7*$Scale, $cy + 7*$Scale, $cx - 7*$Scale, $cy - 1*$Scale)
                $g.DrawLine($ip, $cx, $cy + 7*$Scale, $cx, $cy - 8*$Scale)
                $g.DrawLine($ip, $cx + 7*$Scale, $cy + 7*$Scale, $cx + 7*$Scale, $cy - 4*$Scale)
                $g.DrawLine($ip, $cx - 9*$Scale, $cy + 7*$Scale, $cx + 9*$Scale, $cy + 7*$Scale)
            }
            3 { # Shield / risk
                $pts = @(
                    (New-Object System.Drawing.PointF($cx, ($cy - 9*$Scale))),
                    (New-Object System.Drawing.PointF(($cx + 8*$Scale), ($cy - 5*$Scale))),
                    (New-Object System.Drawing.PointF(($cx + 7*$Scale), ($cy + 3*$Scale))),
                    (New-Object System.Drawing.PointF($cx, ($cy + 9*$Scale))),
                    (New-Object System.Drawing.PointF(($cx - 7*$Scale), ($cy + 3*$Scale))),
                    (New-Object System.Drawing.PointF(($cx - 8*$Scale), ($cy - 5*$Scale)))
                )
                $g.DrawPolygon($ip, $pts)
            }
        }
        $ip.Dispose()
    }

    # Subtle bottom divider + info dot on nav rail
    $dp = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 255, 255, 255), [float](1 * $Scale))
    $g.DrawLine($dp, (16*$Scale), (652*$Scale), (52*$Scale), (652*$Scale))
    $dp.Dispose()

    # Header card container (Top bar: x=84, y=14, w=1180, h=66)
    Draw-Card $g 84 14 1180 66 12 "#1E64B7" "left"
}

function Save-Canvas {
    param($bmpHi, [string]$fileName)
    $bmpOut = New-Object System.Drawing.Bitmap(1280, 720)
    $gOut = [System.Drawing.Graphics]::FromImage($bmpOut)
    $gOut.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $gOut.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $gOut.DrawImage($bmpHi, 0, 0, 1280, 720)
    $gOut.Dispose()
    $path = Join-Path $outDir $fileName
    $bmpOut.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmpOut.Dispose()
    Write-Host "Saved $fileName"
}

function New-Canvas {
    $bmp = New-Object System.Drawing.Bitmap($W, $H)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    return @{ bmp = $bmp; g = $g }
}

# --- PAGE 1: Executive Overview ---
$c = New-Canvas
Draw-BaseFrame $c.g 0
# 5 KPI Cards (y=96, h=96, w=223.2, gap=16)
$kpiColors = @("#1E64B7", "#0D9488", "#0F2A4A", "#10B981", "#EF4444")
for ($i = 0; $i -lt 5; $i++) {
    $kx = 84 + $i * (223.2 + 16)
    Draw-Card $c.g $kx 96 223.2 96 12 $kpiColors[$i] "top"
}
# Row 2 (y=208, h=252): 62% Trend (w=726) + 38% Donut (w=438)
Draw-Card $c.g 84 208 726 252 12
Draw-Card $c.g 826 208 438 252 12
# Row 3 (y=476, h=228): 38% Ship Mode (w=440) + 34% Market (w=392) + 28% Order Status (w=316)
Draw-Card $c.g 84 476 440 228 12
Draw-Card $c.g 540 476 392 228 12
Draw-Card $c.g 948 476 316 228 12
Save-Canvas $c.bmp "bg_01_executive_overview.png"
$c.g.Dispose(); $c.bmp.Dispose()

# --- PAGE 2: Logistics & Shipping ---
$c = New-Canvas
Draw-BaseFrame $c.g 1
# 4 KPI Cards (w=283, gap=16)
$kpiColors2 = @("#1E64B7", "#0F2A4A", "#F59E0B", "#EF4444")
for ($i = 0; $i -lt 4; $i++) {
    $kx = 84 + $i * (283 + 16)
    Draw-Card $c.g $kx 96 283 96 12 $kpiColors2[$i] "top"
}
# Row 2 (y=208, h=256): Map (w=650) + Mode comparison (w=514)
Draw-Card $c.g 84 208 650 256 12
Draw-Card $c.g 750 208 514 256 12
# Row 3 (y=480, h=224): Region x Mode Matrix (w=610) + Delay Histogram (w=554)
Draw-Card $c.g 84 480 610 224 12
Draw-Card $c.g 710 480 554 224 12
Save-Canvas $c.bmp "bg_02_logistics_shipping.png"
$c.g.Dispose(); $c.bmp.Dispose()

# --- PAGE 3: Products & Profitability ---
$c = New-Canvas
Draw-BaseFrame $c.g 2
$kpiColors3 = @("#0D9488", "#F59E0B", "#1E64B7", "#EF4444")
for ($i = 0; $i -lt 4; $i++) {
    $kx = 84 + $i * (283 + 16)
    Draw-Card $c.g $kx 96 283 96 12 $kpiColors3[$i] "top"
}
# Row 2 (y=208, h=252): Scatter (w=646) + Top Categories (w=518)
Draw-Card $c.g 84 208 646 252 12
Draw-Card $c.g 746 208 518 252 12
# Row 3 (y=476, h=228): Full-width Product Table (w=1180)
Draw-Card $c.g 84 476 1180 228 12
Save-Canvas $c.bmp "bg_03_products_profitability.png"
$c.g.Dispose(); $c.bmp.Dispose()

# --- PAGE 4: Risk, Orders & Customers ---
$c = New-Canvas
Draw-BaseFrame $c.g 3
$kpiColors4 = @("#0F2A4A", "#1E64B7", "#EF4444", "#F59E0B")
for ($i = 0; $i -lt 4; $i++) {
    $kx = 84 + $i * (283 + 16)
    Draw-Card $c.g $kx 96 283 96 12 $kpiColors4[$i] "top"
}
# Row 2 (y=208, h=248): Segment Donut/Bar (w=500) + Fraud/Cancel by Payment & Region (w=664)
Draw-Card $c.g 84 208 500 248 12
Draw-Card $c.g 600 208 664 248 12
# Row 3 (y=472, h=232): Full-width High-Risk Orders Table (w=1180)
Draw-Card $c.g 84 472 1180 232 12
Save-Canvas $c.bmp "bg_04_risk_customers.png"
$c.g.Dispose(); $c.bmp.Dispose()
