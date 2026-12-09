$outputFile = Join-Path $env:TEMP "tc_plan_test.json"
$scriptPath = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1"
Start-Process powershell -ArgumentList "-NoProfile", "-Command", "& `"$scriptPath`" -Action analyze-block -BlockNumber 4 -OutputFile `"$outputFile`"" -Wait
Write-Host "Output file exists: $(Test-Path $outputFile)"
if (Test-Path $outputFile) {
    $content = Get-Content $outputFile -Raw -ErrorAction SilentlyContinue
    Write-Host "File length: $($content.Length)"
    Write-Host "Content:"
    Write-Host $content
} else {
    Write-Host "File not created"
}
Remove-Item $outputFile -ErrorAction SilentlyContinue