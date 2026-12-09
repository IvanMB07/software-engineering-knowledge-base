$outputFile = Join-Path $env:TEMP "tc_plan_test.json"
$scriptPath = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1"
$stdoutFile = Join-Path $env:TEMP "tc_out_test.txt"
$stderrFile = Join-Path $env:TEMP "tc_err_test.txt"
$cmd = "-NoProfile -Command & `"$scriptPath`" -Action analyze-block -BlockNumber 4 -OutputFile `"$outputFile`""
$process = Start-Process powershell -ArgumentList "-NoProfile", "-Command", "& `"$scriptPath`" -Action analyze-block -BlockNumber 4 -OutputFile `"$outputFile`"" -Wait -RedirectStandardOutput $stdoutFile -RedirectStandardError $stderrFile -PassThru
Write-Host "Exit code: $($process.ExitCode)"
Write-Host "Output file exists: $(Test-Path $outputFile)"
if (Test-Path $stdoutFile) {
    $stdout = Get-Content $stdoutFile -Raw
    Write-Host "STDOUT length: $($stdout.Length)"
    Write-Host "STDOUT: $stdout"
}
if (Test-Path $stderrFile) {
    $stderr = Get-Content $stderrFile -Raw
    Write-Host "STDERR length: $($stderr.Length)"
    Write-Host "STDERR: $stderr"
}
if (Test-Path $outputFile) {
    $content = Get-Content $outputFile -Raw
    Write-Host "Output file length: $($content.Length)"
    Write-Host "Output file content:"
    Write-Host $content
}
Remove-Item $stdoutFile, $stderrFile, $outputFile -ErrorAction SilentlyContinue