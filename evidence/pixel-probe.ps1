<#
.SYNOPSIS
  Pixel-probe certification tool for evidence screenshots (N11a).

.DESCRIPTION
  Direct pixel sampling of PNG files on disk — the method named in RESULTS.md
  "Evidence certification note": stray-pixel scans for the diagnostic marker
  colors (magenta, green), optional zone color probes at given points, optional
  label-rectangle fill ratios, plus SHA-256 + size per file. Emits JSON.

  Requires PowerShell 7 on Windows (System.Drawing.Common ships with pwsh).
  No external dependencies.

.EXAMPLE
  pwsh -NoProfile -File pixel-probe.ps1 -Files canvas-1440.png,canvas-390.png -Zone "5,5;720,450" -OutJson report.json
.EXAMPLE
  pwsh -NoProfile -File pixel-probe.ps1 -Files marker-visible.png,marker-hidden.png -OutJson marker-report.json
#>
[CmdletBinding()]
param(
  # PNG files; each element may be a single path or comma-separated paths
  [Parameter(Mandatory = $true, Position = 0)]
  [string[]]$Files,

  [string]$OutJson,

  # Per-channel tolerance for marker-color matching (default ±8)
  [int]$Tolerance = 8,

  # Marker colors as R,G,B pairs (default: diagnostic magenta + green)
  [string[]]$MarkerColors = @('255,0,255', '0,255,0'),

  # Zone probes: semicolon-separated x,y sample points, e.g. "5,5;720,450"
  [string]$Zone,

  # Rectangle fill probes: semicolon-separated 'x,y,w,h:R,G,B'
  [string]$Rect
)

Add-Type -TypeDefinition @'
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Runtime.InteropServices;

public static class PixelProbe
{
    static Bitmap Load(string path)
    {
        using (var ms = new MemoryStream(File.ReadAllBytes(path)))
            return new Bitmap(ms);
    }

    static byte[] Pixels(Bitmap bmp)
    {
        var rect = new Rectangle(0, 0, bmp.Width, bmp.Height);
        var data = bmp.LockBits(rect, ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb);
        try
        {
            var buf = new byte[data.Stride * bmp.Height];
            Marshal.Copy(data.Scan0, buf, 0, buf.Length);
            return buf;
        }
        finally { bmp.UnlockBits(data); }
    }

    // Count pixels within per-channel tolerance of (r,g,b). 24bpp rows are B,G,R.
    public static long CountColor(string path, int r, int g, int b, int tol)
    {
        using (var bmp = Load(path))
        {
            var buf = Pixels(bmp);
            int stride = bmp.Width * 3;
            long count = 0;
            for (int y = 0; y < bmp.Height; y++)
            {
                int row = y * stride;
                for (int x = 0; x < bmp.Width; x++)
                {
                    int i = row + x * 3;
                    if (Math.Abs(buf[i] - b) <= tol &&
                        Math.Abs(buf[i + 1] - g) <= tol &&
                        Math.Abs(buf[i + 2] - r) <= tol)
                        count++;
                }
            }
            return count;
        }
    }

    public static string Sample(string path, int x, int y)
    {
        using (var bmp = Load(path))
        {
            if (x < 0 || y < 0 || x >= bmp.Width || y >= bmp.Height)
                return "out-of-bounds";
            var c = bmp.GetPixel(x, y);
            return c.R + "," + c.G + "," + c.B + "," + c.A;
        }
    }

    public static double FillRatio(string path, int x, int y, int w, int h, int r, int g, int b, int tol)
    {
        using (var bmp = Load(path))
        {
            var buf = Pixels(bmp);
            int stride = bmp.Width * 3;
            long hit = 0, total = 0;
            int x1 = Math.Min(x + w, bmp.Width);
            int y1 = Math.Min(y + h, bmp.Height);
            for (int yy = Math.Max(y, 0); yy < y1; yy++)
            {
                int row = yy * stride;
                for (int xx = Math.Max(x, 0); xx < x1; xx++)
                {
                    int i = row + xx * 3;
                    total++;
                    if (Math.Abs(buf[i] - b) <= tol &&
                        Math.Abs(buf[i + 1] - g) <= tol &&
                        Math.Abs(buf[i + 2] - r) <= tol)
                        hit++;
                }
            }
            return total == 0 ? 0 : (double)hit / total;
        }
    }
}
'@ -ReferencedAssemblies @(
  (Join-Path $PSHOME 'System.Drawing.Common.dll'),
  (Join-Path $PSHOME 'System.Drawing.Primitives.dll'),
  (Join-Path $PSHOME 'System.Private.Windows.GdiPlus.dll'),
  (Join-Path $PSHOME 'System.Private.Windows.Core.dll')
)

# Flatten: each element may itself be comma-separated (pwsh -File quirk)
$fileList = @($Files | ForEach-Object { $_ -split ',' } | Where-Object { $_ })

$report = [ordered]@{
  tool      = 'pixel-probe.ps1'
  generated = (Get-Date).ToString('o')
  tolerance = $Tolerance
  files     = @()
}

foreach ($f in $fileList) {
  $resolved = (Resolve-Path $f).Path
  $entry = [ordered]@{
    path    = $resolved
    bytes   = (Get-Item $resolved).Length
    sha256  = (Get-FileHash -Algorithm SHA256 -Path $resolved).Hash
    markers = [ordered]@{}
    zones   = @()
    rects   = @()
  }
  foreach ($mc in $MarkerColors) {
    $p = ($mc -split ',') | ForEach-Object { [int]$_ }
    $entry.markers["rgb($mc)"] = [PixelProbe]::CountColor($resolved, $p[0], $p[1], $p[2], $Tolerance)
  }
  if ($Zone) {
    foreach ($z in ($Zone -split ';' | Where-Object { $_ })) {
      $xy = ($z -split ',') | ForEach-Object { [int]$_ }
      $entry.zones += [ordered]@{
        at   = @($xy[0], $xy[1])
        rgba = ([PixelProbe]::Sample($resolved, $xy[0], $xy[1])) -split ','
      }
    }
  }
  if ($Rect) {
    foreach ($rs in ($Rect -split ';' | Where-Object { $_ })) {
      $coord, $color = $rs -split ':'
      $c = ($color -split ',') | ForEach-Object { [int]$_ }
      $xy = ($coord -split ',') | ForEach-Object { [int]$_ }
      $entry.rects += [ordered]@{
        rect      = @($xy[0], $xy[1], $xy[2], $xy[3])
        color     = $color
        fillRatio = [Math]::Round([PixelProbe]::FillRatio($resolved, $xy[0], $xy[1], $xy[2], $xy[3], $c[0], $c[1], $c[2], $Tolerance), 4)
      }
    }
  }
  $report.files += $entry
}

$json = $report | ConvertTo-Json -Depth 6
if ($OutJson) {
  Set-Content -Path $OutJson -Value $json -Encoding UTF8
  Write-Output "wrote $OutJson"
}
Write-Output $json
