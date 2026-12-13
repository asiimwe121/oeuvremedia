# Downloads the website's fonts into a "fonts" folder next to index.html.
# Run it once from the website folder. It only downloads font files; it changes nothing else.
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$dir = Join-Path $here 'fonts'
New-Item -ItemType Directory -Force -Path $dir | Out-Null

$files = @(
  @{ name = 'instrument-sans-400.woff2'; url = 'https://cdn.jsdelivr.net/fontsource/fonts/instrument-sans@latest/latin-400-normal.woff2' },
  @{ name = 'instrument-sans-500.woff2'; url = 'https://cdn.jsdelivr.net/fontsource/fonts/instrument-sans@latest/latin-500-normal.woff2' },
  @{ name = 'instrument-sans-600.woff2'; url = 'https://cdn.jsdelivr.net/fontsource/fonts/instrument-sans@latest/latin-600-normal.woff2' },
  @{ name = 'unbounded-500.woff2';       url = 'https://cdn.jsdelivr.net/fontsource/fonts/unbounded@latest/latin-500-normal.woff2' },
  @{ name = 'unbounded-700.woff2';       url = 'https://cdn.jsdelivr.net/fontsource/fonts/unbounded@latest/latin-700-normal.woff2' },
  @{ name = 'dm-mono-400.woff2';         url = 'https://cdn.jsdelivr.net/fontsource/fonts/dm-mono@latest/latin-400-normal.woff2' },
  @{ name = 'dm-mono-500.woff2';         url = 'https://cdn.jsdelivr.net/fontsource/fonts/dm-mono@latest/latin-500-normal.woff2' }
)

$ok = 0
foreach ($f in $files) {
  $out = Join-Path $dir $f.name
  try {
    Invoke-WebRequest -Uri $f.url -OutFile $out -UseBasicParsing
    $kb = [math]::Round((Get-Item $out).Length / 1KB)
    if ($kb -lt 5) { Write-Host ("PROBLEM  " + $f.name + " is too small (" + $kb + " KB)") -ForegroundColor Red }
    else { Write-Host ("OK       " + $f.name + " (" + $kb + " KB)") -ForegroundColor Green; $ok++ }
  } catch {
    Write-Host ("PROBLEM  " + $f.name + " could not be downloaded") -ForegroundColor Red
  }
}
Write-Host ""
if ($ok -eq $files.Count) { Write-Host "All 7 fonts are in the fonts folder." -ForegroundColor Green }
else { Write-Host "Some fonts are missing. Copy the red lines and send them to Claude." -ForegroundColor Red }
