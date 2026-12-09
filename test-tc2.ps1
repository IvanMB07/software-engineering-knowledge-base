$scriptPath = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1"
$stdoutFile = Join-Path $env:TEMP "tc_out_test2.txt"
$stderrFile = Join-Path $env:TEMP "tc_err_test2.txt"
$cmd = "-NoProfile -Command & `"$scriptPath`" -Action analyze-block -BlockNumber 4"
Write-Host "Running: powershell $cmd"
$process = Start-Process powershell -ArgumentList $cmd -Wait -RedirectStandardOutput $stdoutFile -RedirectStandardError $stderrFile -PassThru
Write-Host "Exit code: $($process.ExitCode)"
$planJson = Get-Content $stdoutFile -Raw -ErrorAction SilentlyContinue
Write-Host "STDOUT length: $($planJson.Length)"
if ($planJson.Length -gt 0) {
    Write-Host "First 200 chars:"
    Write-Host $planJson.Substring(0, [Math]::Min(200, $planJson.Length))
}
$errContent = Get-Content $stderrFile -Raw -ErrorAction SilentlyContinue
Write-Host "STDERR length: $($errContent.Length)"
if ($errContent.Length -gt 0) {
    Write-Host "STDERR content:"
    Write-Host $errContent
}
Remove-Item $stdoutFile, $stderrFile -ErrorAction SilentlyContinue