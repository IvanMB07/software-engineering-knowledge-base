<#
.SYNOPSIS
    State Manager for SEKB Multi-Agent Orchestrator - Module
.DESCRIPTION
    Handles manifest.json, task queue, and run state persistence.
    Supports recovery from interruptions.
    This is a MODULE - only exports functions, no execution on import.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

function Get-RunDir {
    param([string]$WorkDir, [string]$RunId)
    return Join-Path (Join-Path $WorkDir "runs") $RunId
}

function Get-ManifestPath {
    param([string]$RunDir)
    return Join-Path $RunDir "manifest.json"
}

function Ensure-Directories {
    param([string]$RunDir)
    $dirs = @("tasks", "results", "staging")
    foreach ($d in $dirs) {
        $path = Join-Path $RunDir $d
        if (-not (Test-Path $path)) {
            New-Item -ItemType Directory -Path $path -Force | Out-Null
        }
    }
}

function Init-Run {
    param(
        [string]$WorkDir,
        [string]$Block,
        [string]$BlockName,
        [string]$ConceptsJson
    )
    
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $safeBlockName = $BlockName -replace '\s+', '-' -replace '[^a-zA-Z0-9-]', '' -replace '--+', '-'
    $runId = "RUN-$timestamp-bloque$Block-$safeBlockName"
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
        
        $phases = @("research", "write", "audit", "review", "finalaudit")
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
    
    foreach ($c in $concepts) {
        $conceptDir = Join-Path (Join-Path $runDir "tasks") $c.id
        New-Item -ItemType Directory -Path $conceptDir -Force | Out-Null
    }
    
    return $runId
}

function Load-Manifest {
    param([string]$RunDir)
    $path = Get-ManifestPath $RunDir
    if (Test-Path $path) {
        $json = Get-Content $path -Raw
        return $json | ConvertFrom-Json
    }
    throw "Manifest not found: $path"
}

function Save-Manifest {
    param($Manifest, [string]$RunDir)
    $path = Get-ManifestPath $RunDir
    $Manifest | ConvertTo-Json -Depth 10 | Set-Content $path -Encoding UTF8
}

function Update-Task {
    param(
        [string]$RunDir,
        [string]$ConceptId,
        [string]$Phase,
        [string]$Status,
        [string]$Error = $null,
        [string]$ResultPath = $null
    )
    $manifest = Load-Manifest $RunDir
    $task = $manifest.tasks | Where-Object { $_.concept_id -eq $ConceptId -and $_.phase -eq $Phase } | Select-Object -First 1
    if ($task) {
        $validTransitions = @{
            "queued" = @("running", "failed")
            "running" = @("completed", "failed")
            "completed" = @()
            "failed" = @()
        }
        if ($task.status -ne $Status -and $Status -notin $validTransitions[$task.status]) {
            Write-Warning "Invalid state transition: $($task.status) -> $Status for task $($task.id)"
        }
        $task.status = $Status
        if ($Status -eq "running") { $task.started_at = (Get-Date).ToString("o") }
        if ($Status -in @("completed", "failed")) { $task.completed_at = (Get-Date).ToString("o") }
        if ($Error) { $task.error = $Error }
        if ($ResultPath) { $task.result_path = $ResultPath }
        Save-Manifest $manifest $RunDir
        return $true
    }
    Write-Warning "Task not found: $ConceptId / $Phase"
    return $false
}

function Update-Concept {
    param(
        [string]$RunDir,
        [string]$ConceptId,
        [string]$Status,
        $Results = $null
    )
    $manifest = Load-Manifest $RunDir
    $concept = $manifest.concepts | Where-Object { $_.id -eq $ConceptId } | Select-Object -First 1
    if ($concept) {
        $concept.status = $Status
        if ($Results) { $concept.results = $Results }
        Save-Manifest $manifest $RunDir
        return $true
    }
    Write-Warning "Concept not found: $ConceptId"
    return $false
}

function Get-NextTask {
    param([string]$RunDir, [int]$MaxConcurrent = 3)
    $manifest = Load-Manifest $RunDir
    
    $running = $manifest.tasks | Where-Object { $_.status -eq "running" }
    if ($running.Count -ge $MaxConcurrent) {
        return @{ Status = "CONCURRENCY_LIMIT" }
    }
    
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
            return @{
                Status = "OK"
                TaskId = $task.id
                ConceptId = $task.concept_id
                Phase = $task.phase
            }
        }
    }
    
    return @{ Status = "NO_TASKS_READY" }
}

function Get-ReadyTasks {
    param([string]$RunDir, [int]$MaxConcurrent = 3)
    $manifest = Load-Manifest $RunDir
    
    $running = $manifest.tasks | Where-Object { $_.status -eq "running" }
    $availableSlots = $MaxConcurrent - $running.Count
    if ($availableSlots -le 0) {
        return @()
    }
    
    $readyTasks = New-Object System.Collections.Generic.List[Object]
    $queued = $manifest.tasks | Where-Object { $_.status -eq "queued" }
    foreach ($task in $queued) {
        if ($readyTasks.Count -ge $availableSlots) { break }
        $taskId = $task.id
        $conceptId = $task.concept_id
        $phase = $task.phase
        $taskStatus = $task.status
        
        $concept = $manifest.concepts | Where-Object { $_.id -eq $conceptId } | Select-Object -First 1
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
            $readyTasks.Add([PSCustomObject]@{
                TaskId = $task.id
                ConceptId = $task.concept_id
                Phase = $task.phase
            })
        }
    }
    
    return ,$readyTasks.ToArray()
}

function Get-RunStatus {
    param([string]$RunDir)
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
    
    return [pscustomobject]@{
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
    }
}

function Recover-AbandonedTasks {
    param([string]$RunDir)
    $manifest = Load-Manifest $RunDir
    $recovered = 0
    
    $abandoned = $manifest.tasks | Where-Object { $_.status -eq "running" }
    foreach ($task in $abandoned) {
        $task.status = "queued"
        $task.started_at = $null
        $recovered++
    }
    
    if ($recovered -gt 0) {
        Save-Manifest $manifest $RunDir
        Write-Host "Recovered $recovered abandoned tasks"
    }
    return $recovered
}

Export-ModuleMember -Function @(
    'Get-RunDir',
    'Get-ManifestPath',
    'Ensure-Directories',
    'Init-Run',
    'Load-Manifest',
    'Save-Manifest',
    'Update-Task',
    'Update-Concept',
    'Get-NextTask',
    'Get-ReadyTasks',
    'Get-RunStatus',
    'Recover-AbandonedTasks'
)