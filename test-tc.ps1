$scriptPath = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1"
$stdoutFile = Join-Path $env:TEMP "tc_out_test.txt"
$stderrFile = Join-Path $env:TEMP "tc_err_test.txt"
$cmd = "-NoProfile -Command & `"$scriptPath`" -Action analyze-block -BlockNumber 4"
Start-Process powershell -ArgumentList $cmd -Wait -RedirectStandardOutput $stdoutFile -RedirectStandardError $stderrFile
$planJson = Get-Content $stdoutFile -Raw -ErrorAction SilentlyContinue
Write-Host "STDOUT length: $($planJson.Length)"
Write-Host "STDOUT content (first 500 chars):"
Write-Host $planJson.Substring(0, [Math]::Min(500, $planJson.Length))
Write-Host "---"
Remove-Item $stdoutFile, $stderrFile -ErrorAction SilentlyContinue