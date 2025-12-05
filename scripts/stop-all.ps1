# Photo Proof - Stop All Services (PowerShell)
Write-Host "Stopping all Photo Proof services..." -ForegroundColor Yellow

# Stop by port
$ports = @(8000, 3001, 5000, 8081)
foreach ($port in $ports) {
    $connections = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
    foreach ($conn in $connections) {
        Stop-Process -Id $conn.OwningProcess -Force -ErrorAction SilentlyContinue
    }
}

# Kill processes by name pattern
Get-Process | Where-Object { $_.MainWindowTitle -like "*Photo Proof*" } | Stop-Process -Force -ErrorAction SilentlyContinue

Write-Host "[OK] All services stopped." -ForegroundColor Green
