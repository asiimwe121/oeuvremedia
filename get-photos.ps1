# Puts the free stock photos used on the service pages ("Who it's for" cards) into the images folder.
# The photos come from Unsplash, under the Unsplash License: free to use, including for business, no credit required.
# They are stand-ins. Replace them in Sanity Studio with your own photos whenever you can.
#
# How it works:
#   1st run: opens each photo's page in your browser. Click "Download free" on each one.
#   2nd run: finds those files in your Downloads folder, resizes them for phones and saves them with the right names.
# Run it from the website folder:  powershell -ExecutionPolicy Bypass -File .\get-photos.ps1

$ErrorActionPreference = 'Stop'
$dir = Join-Path $PSScriptRoot 'images'
if (-not (Test-Path $dir)) { New-Item -ItemType Directory $dir | Out-Null }
$downloads = Join-Path $env:USERPROFILE 'Downloads'

$photos = @(
  @{ file = 'aud-business.jpg'; id = 'EOkN2pRjFsg'; by = 'Ali Mkumbwa' },
  @{ file = 'aud-community.jpg'; id = '0EyB7GmdMHU'; by = 'Lisa Marie Theck' },
  @{ file = 'aud-schools.jpg'; id = 'kPkRpy6pIIg'; by = 'Rewired Digital' },
  @{ file = 'aud-celebrations.jpg'; id = 'e5ch_tqTP84'; by = 'Lisa Marie Theck' },
  @{ file = 'aud-conferences.jpg'; id = 'AsxOJcsaR4g'; by = 'Carlos Gil' },
  @{ file = 'aud-creators.jpg'; id = 'QfUf2ZLml5I'; by = 'Vitaly Gariev' },
  @{ file = 'aud-tourism.jpg'; id = 'Gq9DqlF2H7I'; by = 'Rafael Peier' },
  @{ file = 'aud-tech.jpg'; id = 'kwzWjTnDPLk'; by = 'NESA by Makers' }
)

function Save-Small($from, $to) {
  # keeps each photo light for phones: anything wider than 1400 px is saved at 1200 px wide
  Add-Type -AssemblyName System.Drawing
  $img = [System.Drawing.Image]::FromFile($from)
  $w = [Math]::Min(1200, $img.Width)
  $h = [int]($img.Height * $w / $img.Width)
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'
  $g.DrawImage($img, 0, 0, $w, $h)
  $img.Dispose(); $g.Dispose()
  $enc = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
  $q = New-Object System.Drawing.Imaging.EncoderParameters 1
  $q.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 82L
  $bmp.Save($to, $enc, $q); $bmp.Dispose()
}

$ok = 0; $opened = 0
foreach ($p in $photos) {
  $out = Join-Path $dir $p.file
  if (Test-Path $out) { Write-Host "Already there: $($p.file)"; $ok++; continue }
  $found = Get-ChildItem -Path $downloads -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like "*$($p.id)*" -and $_.Extension -match '^\.(jpe?g|png|webp)$' } |
    Sort-Object LastWriteTime -Descending | Select-Object -First 1
  if ($found) {
    try { Save-Small $found.FullName $out } catch { Copy-Item $found.FullName $out -Force }
    Write-Host "Saved: $($p.file)   (photo by $($p.by) on Unsplash)" -ForegroundColor Green
    $ok++
  } else {
    Start-Process "https://unsplash.com/photos/$($p.id)"
    $opened++
    Start-Sleep -Milliseconds 700
  }
}
Write-Host ""
Write-Host "Done: $ok of $($photos.Count) photos are in the images folder."
if ($opened) {
  Write-Host "$opened photo page(s) opened in your browser. On each one, click 'Download free'." -ForegroundColor Yellow
  Write-Host "When they have all downloaded, run this script again." -ForegroundColor Yellow
}
