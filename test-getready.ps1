Import-Module "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\05-gobierno\SEKB-Multi-Agent-Orchestrator\scripts\lib\StateManager.psm1" -Force

$runDir = "C:\Users\Lenovo\Documents\Ivan\Software Engineering Knowledge Base\.sekb-work\runs\RUN-20261209-131608-bloque4-Arquitectura-de-software"
$readyTasks = Get-ReadyTasks -RunDir $runDir -MaxConcurrent 1
Write-Host "Ready tasks count: $($readyTasks.Count)"
if ($readyTasks.Count -gt 0) {
    $taskInfo = $readyTasks[0]
    Write-Host "TaskId: $($taskInfo.TaskId)"
    Write-Host "ConceptId: $($taskInfo.ConceptId)"
    Write-Host "Phase: $($taskInfo.Phase)"
    Write-Host "TaskId type: $($taskInfo.TaskId.GetType().FullName)"
    Write-Host "ConceptId type: $($taskInfo.ConceptId.GetType().FullName)"
    Write-Host "Phase type: $($taskInfo.Phase.GetType().FullName)"
} else {
    Write-Host "No ready tasks"
}