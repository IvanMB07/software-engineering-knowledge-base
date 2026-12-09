$planJson = & 'C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1' -Action analyze-block -BlockNumber 4
$plan = $planJson | ConvertFrom-Json
Write-Host "Plan type: $($plan.GetType().FullName)"
Write-Host "Concepts type: $($plan.concepts.GetType().FullName)"
Write-Host "Concepts count: $($plan.concepts.Count)"
$plan.concepts | ForEach-Object { 
    Write-Host "  - id=$($_.id), title=$($_.title), type=$($_.type), status=$($_.status), statusType=$($_.status.GetType().FullName)"
}
$conceptsToProcess = $plan.concepts | Where-Object { $_.status -eq 'pending' } | Select-Object -First 3
Write-Host "Objects to process: $($conceptsToProcess.Count)"
$conceptsToProcess | ForEach-Object { Write-Host "  - $($_.id) - $($_.title) - $($_.status)" }