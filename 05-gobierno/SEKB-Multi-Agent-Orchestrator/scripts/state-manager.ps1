<#
.SYNOPSIS
    State Manager for SEKB Multi-Agent Orchestrator
.DESCRIPTION
    Handles manifest.yaml, task queue, and run state persistence.
    Supports recovery from interruptions.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

param(
    [string]$Action = "init",  # init, load, save, update-task, update-concept, get-next, get-status
    [string]$RunId,
    [string]$Block,
    [string]$BlockName,
    [string]$ConceptsJson,     # JSON array of concept objects
    [string]$TaskConceptId,
    [string]$TaskPhase,
    [string]$TaskStatus,       # queued, running, completed, failed
    [string]$TaskError,
    [string]$TaskResult,
    [string]$ConceptStatus,    # pending, researching, writing, validating, reviewing, correcting, auditing, integrating, done, failed
    [string]$WorkDir = ".\.sekb-work"
)

$ErrorActionPreference = "Stop"

function Get-RunDir {
    param($WorkDir, $RunId)
    return Join-Path $WorkDir "runs" $RunId
}

function Get-ManifestPath {
    param($RunDir)
    return Join-Path $RunDir "manifest.yaml"
}

function Ensure-Directories {
    param($RunDir)
    $dirs = @("tasks", "results", "staging")
    foreach ($d in $dirs) {
        $path = Join-Path $RunDir $d
        if (-not (Test-Path $path)) {
            New-Item -ItemType Directory -Path $path -Force | Out-Null
        }
    }
}

function Init-Run {
    param($WorkDir, $Block, $BlockName, $ConceptsJson)
    
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $runId = "RUN-$timestamp-bloque$Block-$($BlockName -replace '\s+', '-' -replace '[^a-zA-Z0-9-]', '')"
    $runDir = Get-RunDir $WorkDir $runId
    Ensure-Directories $runDir
    
    $concepts = $ConceptsJson | ConvertFrom-Json
    
    $manifest = [pscustomobject]@{
        run_id = $runId
        timestamp = (Get-Date).ToString("o")
        block = $Block
        block_name = $BlockName
        status = "in_progress"
        concepts = @()
        tasks = @()
    }
    
    $taskId = 0
    foreach ($c in $concepts) {
        $conceptId = $c.id
        $manifest.concepts += [pscustomobject]@{
            id = $conceptId
            title = $c.title
            type = $c.type
            scopes = $c.scopes
            status = "pending"
            dependencies = $c.dependencies
            assigned_agent = $null
            attempts = 0
            results = [pscustomobject]@{
                research = $null
                draft = $null
                review = $null
                audit = $null
                final = $null
            }
        }
        
        # Create task for each phase
        $phases = @("research", "write", "audit", "review")
        foreach ($phase in $phases) {
            $taskId++
            $manifest.tasks += [pscustomobject]@{
                id = "task-$($taskId.ToString('000'))"
                concept_id = $conceptId
                phase = $phase
                status = "queued"
                started_at = $null
                completed_at = $null
                error = $null
                result_path = $null
            }
        }
    }
    
    $manifestPath = Get-ManifestPath $runDir
    $manifest | ConvertTo-Json -Depth 10 | Set-Content $manifestPath -Encoding UTF8
    
    # Create concept task directories
    foreach ($c in $concepts) {
        $conceptDir = Join-Path $runDir "tasks" $c.id
        New-Item -ItemType Directory -Path $conceptDir -Force | Out-Null
    }
    
    Write-Host $runId
    return $runId
}

function Load-Manifest {
    param($RunDir)
    $path = Get-ManifestPath $RunDir
    if (Test-Path $path) {
        $json = Get-Content $path -Raw
        return $json | ConvertFrom-Json
    }
    throw "Manifest not found: $path"
}

function Save-Manifest {
    param($Manifest, $RunDir)
    $path = Get-ManifestPath $RunDir
    $Manifest | ConvertTo-Json -Depth 10 | Set-Content $path -Encoding UTF8
}

function Update-Task {
    param($RunDir, $ConceptId, $Phase, $Status, $Error, $ResultPath)
    $manifest = Load-Manifest $RunDir
    $task = $manifest.tasks | Where-Object { $_.concept_id -eq $ConceptId -and $_.phase -eq $Phase } | Select-Object -First 1
    if ($task) {
        $task.status = $Status
        if ($Status -eq "running") { $task.started_at = (Get-Date).ToString("o") }
        if ($Status -in @("completed", "failed")) { $task.completed_at = (Get-Date).ToString("o") }
        if ($Error) { $task.error = $Error }
        if ($ResultPath) { $task.result_path = $ResultPath }
        Save-Manifest $manifest $RunDir
        Write-Host "Task $($task.id) updated: $Status"
    } else {
        Write-Warning "Task not found: $ConceptId / $Phase"
    }
}

function Update-Concept {
    param($RunDir, $ConceptId, $Status, $Results)
    $manifest = Load-Manifest $RunDir
    $concept = $manifest.concepts | Where-Object { $_.id -eq $ConceptId } | Select-Object -First 1
    if ($concept) {
        $concept.status = $Status
        if ($Results) { $concept.results = $Results }
        # Check if all tasks for this concept are done
        $conceptTasks = $manifest.tasks | Where-Object { $_.concept_id -eq $ConceptId }
        $allDone = $conceptTasks | Where-Object { $_.status -ne "completed" }
        if ($allDone.Count -eq 0 -and $Status -eq "done") {
            # All tasks done
        }
        Save-Manifest $manifest $RunDir
        Write-Host "Concept $ConceptId status: $Status"
    } else {
        Write-Warning "Concept not found: $ConceptId"
    }
}

function Get-NextTask {
    param($RunDir, $MaxConcurrent)
    $manifest = Load-Manifest $RunDir
    
    # Count currently running tasks
    $running = $manifest.tasks | Where-Object { $_.status -eq "running" }
    if ($running.Count -ge $MaxConcurrent) {
        Write-Host "CONCURRENCY_LIMIT"
        return
    }
    
    # Find queued tasks whose dependencies are met
    $queued = $manifest.tasks | Where-Object { $_.status -eq "queued" }
    foreach ($task in $queued) {
        $concept = $manifest.concepts | Where-Object { $_.id -eq $task.concept_id } | Select-Object -First 1
        $depsMet = $true
        if ($concept.dependencies) {
            foreach ($dep in $concept.dependencies) {
                $depConcept = $manifest.concepts | Where-Object { $_.id -eq $dep } | Select-Object -First 1
                if ($depConcept -and $depConcept.status -ne "done") {
                    $depsMet = $false
                    break
                }
            }
        }
        if ($depsMet) {
            Write-Host "$($task.id)|$($task.concept_id)|$($task.phase)"
            return
        }
    }
    
    Write-Host "NO_TASKS_READY"
}

function Get-Status {
    param($RunDir)
    $manifest = Load-Manifest $RunDir
    
    $total = $manifest.concepts.Count
    $done = ($manifest.concepts | Where-Object { $_.status -eq "done" }).Count
    $failed = ($manifest.concepts | Where-Object { $_.status -eq "failed" }).Count
    $inProgress = ($manifest.concepts | Where-Object { $_.status -notin @("pending", "done", "failed") }).Count
    
    $taskStats = @{}
    $phases = @("research", "write", "audit", "review")
    foreach ($p in $phases) {
        $taskStats[$p] = @{
            queued = ($manifest.tasks | Where-Object { $_.phase -eq $p -and $_.status -eq "queued" }).Count
            running = ($manifest.tasks | Where-Object { $_.phase -eq $p -and $_.status -eq "running" }).Count
            completed = ($manifest.tasks | Where-Object { $_.phase -eq $p -and $_.status -eq "completed" }).Count
            failed = ($manifest.tasks | Where-Object { $_.phase -eq $p -and $_.status -eq "failed" }).Count
        }
    }
    
    [pscustomobject]@{
        run_id = $manifest.run_id
        block = $manifest.block
        block_name = $manifest.block_name
        status = $manifest.status
        concepts = @{
            total = $total
            done = $done
            failed = $failed
            in_progress = $inProgress
            pending = $total - $done - $failed - $inProgress
        }
        tasks = $taskStats
    } | ConvertTo-Json -Depth 5 | Write-Host
}

# Main dispatcher
switch ($Action) {
    "init" {
        if (-not $Block -or -not $BlockName -or -not $ConceptsJson) {
            throw "init requires -Block, -BlockName, -ConceptsJson"
        }
        Init-Run $WorkDir $Block $BlockName $ConceptsJson
    }
    "load" {
        if (-not $RunId) { throw "load requires -RunId" }
        $runDir = Get-RunDir $WorkDir $RunId
        Load-Manifest $runDir | ConvertTo-Json -Depth 10 | Write-Host
    }
    "update-task" {
        if (-not $RunId -or -not $TaskConceptId -or -not $TaskPhase -or -not $TaskStatus) {
            throw "update-task requires -RunId, -TaskConceptId, -TaskPhase, -TaskStatus"
        }
        $runDir = Get-RunDir $WorkDir $RunId
        Update-Task $runDir $TaskConceptId $TaskPhase $TaskStatus $TaskError $TaskResult
    }
    "update-concept" {
        if (-not $RunId -or -not $TaskConceptId -or -not $ConceptStatus) {
            throw "update-concept requires -RunId, -TaskConceptId, -ConceptStatus"
        }
        $runDir = Get-RunDir $WorkDir $RunId
        Update-Concept $runDir $TaskConceptId $ConceptStatus $null
    }
    "get-next" {
        if (-not $RunId) { throw "get-next requires -RunId" }
        $runDir = Get-RunDir $WorkDir $RunId
        Get-NextTask $runDir 3
    }
    "status" {
        if (-not $RunId) { throw "status requires -RunId" }
        $runDir = Get-RunDir $WorkDir $RunId
        Get-Status $runDir
    }
    default {
        throw "Unknown action: $Action"
    }
}