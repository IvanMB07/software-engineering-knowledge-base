Import-Module "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\lib\StateManager.psm1" -Force

$runDir = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\.sekb-work\runs\RUN-20261209-131608-bloque4-Arquitectura-de-software"
$manifest = Load-Manifest -RunDir $runDir

Write-Host "Tasks in manifest:"
$manifest.tasks | ForEach-Object { Write-Host "  $($_.id) - $($_.concept_id) - $($_.phase) - $($_.status)" }

# Test Update-Task
Write-Host "--- Testing Update-Task ---"
$task = $manifest.tasks | Where-Object { $_.concept_id -eq 'qu-es-arquitectura-y-qu-decisiones-incluye' -and $_.phase -eq 'research' } | Select-Object -First 1
if ($task) {
    Write-Host "Found task: $($task.id) - $($task.concept_id) - $($task.phase) - $($task.status)"
    $result = Update-Task -RunDir $runDir -ConceptId 'qu-es-arquitectura-y-qu-decisiones-incluye' -Phase 'research' -Status 'running'
    Write-Host "Update-Task result: $result"
} else {
    Write-Host "Task not found with exact match"
}

# Test with different case
Write-Host "--- Testing with different case ---"
$task2 = $manifest.tasks | Where-Object { $_.concept_id -eq 'QU-ES-ARQUITECTURA-Y-QU-DECISIONES-INCLUYE' -and $_.phase -eq 'RESEARCH' } | Select-Object -First 1
if ($task2) {
    Write-Host "Found with different case: $($task2.id)"
} else {
    Write-Host "Not found with different case"
}