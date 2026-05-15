Write-Host "=============================="
Write-Host "Name: Ali Cay"
Write-Host "Email: alicay700416@student.jenseneducation.se"
Write-Host "Date: $(Get-Date)"
Write-Host "Hostname: $env:COMPUTERNAME"

$ip = Get-NetIPAddress -AddressFamily IPv4 |
Where-Object {
    $_.IPAddress -notlike "127.*" -and
    $_.IPAddress -notlike "169.254*"
} |
Select-Object -First 1 -ExpandProperty IPAddress

Write-Host "IP Address: $ip"
Write-Host "=============================="