# Надсилає всі URL із sitemap.xml в IndexNow (Bing та інші).
# Запуск: powershell -ExecutionPolicy Bypass -File .\indexnow.ps1
$key  = "a510230a98e74de68c1559a5b85806a2"
$host_ = "keysos.kyiv.ua"
[xml]$sm = Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\sitemap.xml"
$urls = @($sm.urlset.url | ForEach-Object { $_.loc.Trim() })
Write-Host "URL у sitemap: $($urls.Count)"
$body = @{
  host        = $host_
  key         = $key
  keyLocation = "https://$host_/$key.txt"
  urlList     = $urls
} | ConvertTo-Json
$r = Invoke-WebRequest -Uri "https://api.indexnow.org/indexnow" -Method Post `
  -ContentType "application/json; charset=utf-8" `
  -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) -UseBasicParsing
Write-Host "Відповідь: $($r.StatusCode) (200/202 = прийнято)"
