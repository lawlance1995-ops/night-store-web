$cred = "protocol=https`nhost=github.com`n`n" | & "C:\Program Files\Git\cmd\git.exe" credential fill
$token = ($cred | Where-Object { $_ -like "password=*" }) -replace "^password=",""
$headers = @{ Authorization = "Bearer $token"; Accept = "application/vnd.github+json"; "X-GitHub-Api-Version" = "2022-11-28" }
$body = @{ source = @{ branch = "main"; path = "/" } } | ConvertTo-Json
try {
  $r = Invoke-RestMethod -Method Post -Uri "https://api.github.com/repos/lawlance1995-ops/night-store-web/pages" -Headers $headers -Body $body -ContentType "application/json"
  "CREATED $($r.html_url) status=$($r.status)" | Out-File D:\night-store-web\pages.log
} catch {
  $code = $_.Exception.Response.StatusCode.value__
  if ($code -eq 409) {
    $r = Invoke-RestMethod -Method Get -Uri "https://api.github.com/repos/lawlance1995-ops/night-store-web/pages" -Headers $headers
    "EXISTS $($r.html_url) status=$($r.status)" | Out-File D:\night-store-web\pages.log
  } else {
    "ERROR $code $($_.Exception.Message)" | Out-File D:\night-store-web\pages.log
  }
}
