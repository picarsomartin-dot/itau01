param([Parameter(Mandatory)][string]$Url, [string]$Destino = ".\espejo")
$ua = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36"
$base = ([Uri]$Url).GetLeftPart([UriPartial]::Authority)
New-Item -ItemType Directory -Force -Path $Destino | Out-Null
$html = (& curl.exe -sSL --retry 5 --retry-delay 2 --retry-all-errors -A $ua $Url) -join "`n"
$urls = @()
$urls += [regex]::Matches($html, '(?:src|href)="([^"]+)"') | ForEach-Object { $_.Groups[1].Value }
$urls += [regex]::Matches($html, "url\(([^)]+)\)") | ForEach-Object { $_.Groups[1].Value.Trim("'", '"') }
$n = 0
foreach ($u in ($urls | Select-Object -Unique)) {
  if ($u -match '^(data:|#|mailto:|javascript:)') { continue }
  $abs = if ($u -match '^https?://') { $u } elseif ($u.StartsWith('/')) { $base + $u } else { $base + '/' + $u }
  $rel = ([Uri]$abs).AbsolutePath.TrimStart('/')
  if (-not $rel) { continue }
  $out = Join-Path $Destino $rel
  New-Item -ItemType Directory -Force -Path (Split-Path $out) | Out-Null
  & curl.exe -sSL --retry 5 --retry-delay 2 --retry-all-errors -A $ua -o $out $abs 2>$null
  $n++
}
$html = $html.Replace($base + '/', './').Replace($base, '.')
$html | Set-Content (Join-Path $Destino 'pagina.html') -Encoding utf8
"Descargados: $n archivos"
