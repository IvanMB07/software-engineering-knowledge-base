$planJson = & 'C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\task-coordinator.ps1' -Action analyze-block -BlockNumber 4 2>$null
$plan = $planJson | ConvertFrom-Json
Write-Host "Plan concepts count:" $plan.concepts.Count
$pending = $plan.concepts | Where-Object { $_.status -eq 'pending' }
Write-Host "Pending count:" $pending.Count
$pending | ForEach-Object { Write-Host "  - $($_.id) - $($_.title) - $($_.status)" }