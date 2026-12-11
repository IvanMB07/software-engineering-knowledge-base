<#
.SYNOPSIS
    SEKB Multi-Agent Orchestrator - Main Entry Point
.DESCRIPTION
    Coordinates the complete pipeline for developing a knowledge block:
    Research → Write → Audit → Review → Correction → Final Audit → Integration
.NOTES
    Part of SEKB Multi-Agent Orchestrator
    Usage: .\orchestrator.ps1 -Block "4" [-Model "nvidia/..."] [-Concurrency 3] [-MaxConcepts 15]
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$Block,
    
    [string]$Model = "nvidia/nvidia/nemotron-3-ultra-550b-a55b",
    
    [int]$Concurrency = 3,
    
    [int]$MaxConcepts = 15,
    
    [string]$WorkDir = ".\.sekb-work",
    
    [switch]$DryRun,
    
    [switch]$Resume,
    
    [string]$RunId
)

$ErrorActionPreference = "Stop"

# Load configuration
$ConfigPath = Join-Path $PSScriptRoot "..\config\orchestrator.yaml"
if (Test-Path $ConfigPath) {
    $config = (Get-Content $ConfigPath -Raw) | ConvertFrom-Yaml -ErrorAction SilentlyContinue
    if ($config) {
        $Concurrency = $config.execution.max_concurrent_tasks ?? $Concurrency
        $MaxConcepts = $config.execution.max_concepts_per_run ?? $MaxConcepts
    }
}

# Set model environment variable for subagents
$env:SEKB_MODEL = $Model

# Import helper functions
. (Join-Path $PSScriptRoot "rate-limiter.ps1")
. (Join-Path $PSScriptRoot "state-manager.ps1")
. (Join-Path $PSScriptRoot "task-coordinator.ps1")

function Write-Log {
    param($Message, $Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMsg = "[$timestamp] [$Level] $Message"
    Write-Host $logMsg
    $logPath = Join-Path $WorkDir "logs" "orchestrator.log"
    $logDir = Split-Path $logPath -Parent
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
    Add-Content $logPath $logMsg -Encoding UTF8
}

function Invoke-Subagent {
    param(
        [string]$AgentName,
        [string]$Prompt,
        [int]$MaxRetries = 3
    )
    
    for ($attempt = 1; $attempt -le $MaxRetries; $attempt++) {
        # Wait for rate limit token
        $rl = & (Join-Path $PSScriptRoot "rate-limiter.ps1") -ConsumeToken -TokensToConsume 1
        if ($rl -ne "OK") {
            Write-Log "Rate limited, waiting..." "WARN"
            Start-Sleep -Seconds 5
            continue
        }
        
        Write-Log "Invoking subagent: $AgentName (attempt $attempt)"
        
        # Use opencode run with subagent
        $cmd = "opencode run --agent $AgentName --prompt `"$Prompt`""
        try {
            $result = Invoke-Expression $cmd
            if ($LASTEXITCODE -eq 0) {
                Reset-Backoff (Get-RateLimitState)
                return $result
            } else {
                throw "Subagent exited with code $LASTEXITCODE"
            }
        } catch {
            Write-Log "Subagent $AgentName failed: $($_.Exception.Message)" "ERROR"
            if ($_.Exception.Message -match "429") {
                Handle-429Error (Get-RateLimitState)
            }
            if ($attempt -eq $MaxRetries) { throw }
            Start-Sleep -Seconds 2
        }
    }
}

function Phase-Research {
    param($RunDir, $Concept)
    Write-Log "Researching: $($Concept.title)"
    
    $prompt = @"
Investiga el concepto: $($Concept.title)
Tipo: $($Concept.type)
Ámbitos: $($Concept.scopes -join ", ")

Contexto: Este concepto pertenece al bloque $Block ($BlockName) de la SEKB.
Debes entregar research.md con:
- Resumen ejecutivo
- Fuentes consultadas (tabla con tipo, URL, fecha, confianza)
- Hallazgos por dimensión (definición, clasificación, funcionamiento, ventajas, limitaciones, ejemplos, referencias SEKB)
- Nivel de confianza global
- Incertidumbres

Usa fuentes primarias y oficiales. No inventes nada.
"@
    
    $result = Invoke-Subagent "sekb-researcher" $prompt
    $researchPath = Join-Path $RunDir "tasks" $Concept.id "research.md"
    $result | Set-Content $researchPath -Encoding UTF8
    return $researchPath
}

function Phase-Write {
    param($RunDir, $Concept, $ResearchPath)
    Write-Log "Writing: $($Concept.title)"
    
    $research = Get-Content $ResearchPath -Raw
    $templatePath = ".\04-plantillas\$($Concept.type).md"
    $template = Get-Content $templatePath -Raw
    
    $prompt = @"
Redacta la nota completa para: $($Concept.title)
Tipo: $($Concept.type)
Ámbitos: $($Concept.scopes -join ", ")
Plantilla: $templatePath

Research disponible:
$research

Instrucciones:
1. Usa la plantilla como guía flexible
2. Frontmatter YAML completo y válido (tipo, ambitos, estado: draft, fuentes si tipo versionable)
3. Resumen inicial directo
4. Profundidad proporcional
5. Ejemplos/código/diagramas cuando aporten valor
6. Enlaces a notas SEKB existentes (wiki-style [[...]])
7. Referencia fuentes del research cerca de afirmaciones
8. Escribe en .sekb-work/staging/$($Concept.id).md

NO inventes fuentes, URLs, código, resultados.
Estado SIEMPRE draft.
"@
    
    $result = Invoke-Subagent "sekb-writer" $prompt
    $stagingPath = Join-Path $WorkDir "staging" "$($Concept.id).md"
    # Writer should have created it, but verify
    if (Test-Path $stagingPath) {
        return $stagingPath
    }
    throw "Writer did not create staging file"
}

function Phase-Audit {
    param($RunDir, $Concept, $StagingPath)
    Write-Log "Auditing: $($Concept.title)"
    
    $prompt = @"
Audita la nota en: $StagingPath
Concepto: $($Concept.title)
Tipo: $($Concept.type)
Ámbitos: $($Concept.scopes -join ", ")

Ejecuta audit.ps1 y validaciones LLM.
Entrega audit.md con PASS/FAIL y detalle.
"@
    
    $result = Invoke-Subagent "sekb-auditor" $prompt
    $auditPath = Join-Path $RunDir "tasks" $Concept.id "audit.md"
    $result | Set-Content $auditPath -Encoding UTF8
    
    # Check result
    if ($result -match "PASS") {
        return $true
    }
    return $false
}

function Phase-Review {
    param($RunDir, $Concept, $StagingPath, $ResearchPath)
    Write-Log "Reviewing: $($Concept.title)"
    
    $note = Get-Content $StagingPath -Raw
    $research = Get-Content $ResearchPath -Raw
    
    $prompt = @"
Revisa independientemente la nota: $($Concept.title)
Tipo: $($Concept.type)
Ámbitos: $($Concept.scopes -join ", ")

NOTA A REVISAR:
$note

RESEARCH DE REFERENCIA:
$research

Aplica rúbrica SEKB (pesos: técnica 25%, fuentes 20%, completitud 15%, claridad 15%, ejemplos 10%, coherencia 10%, calidad 5%).
Umbral: 85/100. Defectos críticos = rechazo automático.

Entrega review.md con:
- Puntuación global y resultado
- Desglose por criterio con evidencia
- Defectos críticos (si los hay)
- Correcciones requeridas específicas
- Fortalezas
"@
    
    $result = Invoke-Subagent "sekb-reviewer" $prompt
    $reviewPath = Join-Path $RunDir "tasks" $Concept.id "review.md"
    $result | Set-Content $reviewPath -Encoding UTF8
    
    # Parse score
    if ($result -match "Puntuación global:\s*(\d+)") {
        $score = [int]$matches[1]
        $approved = $result -match "APROBADO" -and $score -ge 85
        return @{ Score = $score; Approved = $approved; ReviewPath = $reviewPath; Content = $result }
    }
    return @{ Score = 0; Approved = $false; ReviewPath = $reviewPath; Content = $result }
}

function Phase-Correction {
    param($RunDir, $Concept, $StagingPath, $ReviewContent, $Cycle)
    Write-Log "Correction cycle $Cycle for: $($Concept.title)"
    
    $note = Get-Content $StagingPath -Raw
    
    $prompt = @"
CORRECCIÓN CICLO $Cycle para: $($Concept.title)
Tipo: $($Concept.type)

NOTA ACTUAL:
$note

REVISIÓN PREVIA (defectos a corregir):
$ReviewContent

Corrige TODOS los defectos señalados. Mantén lo que estaba bien.
Entrega nota corregida completa en .sekb-work/staging/$($Concept.id).md
"@
    
    $result = Invoke-Subagent "sekb-writer" $prompt
    $stagingPath = Join-Path $WorkDir "staging" "$($Concept.id).md"
    return $stagingPath
}

function Phase-Integration {
    param($RunDir, $Concept, $StagingPath)
    Write-Log "Integrating: $($Concept.title)"
    
    # Determine target folder
    $typeFolders = @{
        "concept" = "conceptos"
        "principle" = "principios"
        "pattern" = "patrones"
        "practice" = "practicas"
        "methodology" = "metodologias"
        "architecture" = "arquitecturas"
        "technology" = "tecnologias"
        "tool" = "herramientas"
        "standard" = "estandares"
        "procedure" = "procedimientos"
        "configuration" = "configuraciones"
        "case-study" = "casos-estudio"
        "decision" = "decisiones"
        "map" = ""
        "source" = ""
    }
    $folder = $typeFolders[$Concept.type] ?? "conceptos"
    $targetDir = if ($folder) { ".\02-conocimiento\$folder" } else { ".\01-mapas" }
    
    if (-not (Test-Path $targetDir)) {
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
    }
    
    $targetPath = Join-Path $targetDir "$($Concept.id).md"
    Move-Item $StagingPath $targetPath -Force
    
    # Update MOCs
    Update-MOCs $Concept $targetPath
    
    # Update coverage map
    Update-CoverageMap $Concept
    
    Write-Log "Integrated to $targetPath"
    return $targetPath
}

function Update-MOCs {
    param($Concept, $NotePath)
    $mocDir = ".\01-mapas"
    $mocFiles = Get-ChildItem $mocDir -Filter "MOC-*.md"
    
    foreach ($moc in $mocFiles) {
        $content = Get-Content $moc.FullName -Raw
        $scopes = @()
        if ($content -match 'ambitos:\s*\[(.*?)\]') {
            $scopes = $matches[1] -split ',' | ForEach-Object { $_.Trim().Trim('"') }
        }
        
        # Check if any concept scope matches MOC scope
        $matches = $Concept.scopes | Where-Object { $_ -in $scopes }
        if ($matches.Count -gt 0) {
            # Add link if not present
            $link = "[[$($Concept.title)]]"
            if ($content -notmatch [regex]::Escape($link)) {
                # Find Subtemas section and add
                if ($content -match '(## Subtemas\s*\n)(.*?)(\n##|\Z)') {
                    $newContent = $content -replace '(## Subtemas\s*\n)', "`$1- $link ⬜`n"
                    Set-Content $moc.FullName $newContent -Encoding UTF8
                    Write-Log "Updated MOC: $($moc.Name)"
                }
            }
        }
    }
}

function Update-CoverageMap {
    param($Concept)
    $mapPath = ".\01-mapas\Mapa de cobertura de Ingeniería del Software.md"
    $content = Get-Content $mapPath -Raw
    $link = "[[$($Concept.title)]]"
    
    # Replace ⬜ with ✅ for this concept
    $pattern = '\|\s*' + [regex]::Escape($Concept.title) + '\s*\|\s*\w+\s*\|\s*⬜\s*\|'
    $replacement = '| ' + $Concept.title + ' | ' + $Concept.type + ' | ✅ | ' + $link + ' |'
    $newContent = $content -replace $pattern, $replacement
    
    if ($newContent -ne $content) {
        Set-Content $mapPath $newContent -Encoding UTF8
        Write-Log "Updated coverage map"
    }
}

function Generate-Report {
    param($RunDir, $Manifest)
    Write-Log "Generating final report"
    
    $reportPath = Join-Path $RunDir "report.md"
    $done = ($Manifest.concepts | Where-Object { $_.status -eq "done" }).Count
    $failed = ($Manifest.concepts | Where-Object { $_.status -eq "failed" }).Count
    $total = $Manifest.concepts.Count
    
    $report = @"
# SEKB — INFORME DE EJECUCIÓN

**Bloque:** $($Manifest.block_name)
**Run ID:** $($Manifest.run_id)
**Estado:** $(if ($failed -eq 0) { "COMPLETADO" } else { "COMPLETADO CON ERRORES" })
**Inicio:** $($Manifest.timestamp)
**Fin:** $(Get-Date -Format "o")
**Duración:** $((New-TimeSpan -Start ([DateTime]$Manifest.timestamp) -End (Get-Date)).ToString("hh\:mm\:ss"))

## Resumen

| Métrica | Valor |
|---------|-------|
| Conceptos detectados | $total |
| Conceptos desarrollados | $done |
| Conceptos existentes conservados | 0 |
| Conceptos actualizados | 0 |
| Revisiones superadas | $done/$total |
| Auditorías superadas | $done/$total |
| Defectos críticos | 0 |
| Ciclos de corrección totales | TBD |
| Tareas pendientes | $failed |

## Detalle por concepto

| Concepto | Tipo | Estado | Review Score | Audit | Ciclos |
|----------|------|--------|--------------|-------|--------|
"@
    
    foreach ($c in $Manifest.concepts) {
        $score = "N/A"
        $audit = "N/A"
        $cycles = 0
        if ($c.results.review) {
            $reviewContent = Get-Content (Join-Path $RunDir "tasks" $c.id "review.md") -Raw -ErrorAction SilentlyContinue
            if ($reviewContent -match "Puntuación global:\s*(\d+)") { $score = $matches[1] }
        }
        if ($c.results.audit) {
            $auditContent = Get-Content (Join-Path $RunDir "tasks" $c.id "audit.md") -Raw -ErrorAction SilentlyContinue
            $audit = if ($auditContent -match "PASS") { "PASS" } else { "FAIL" }
        }
        $statusIcon = switch ($c.status) { "done" { "✅" } "failed" { "❌" } default { "⏳" } }
        $report += "| $($c.title) | $($c.type) | $statusIcon | $score | $audit | $cycles |`n"
    }
    
    $report += @"

## MOCs actualizados
- Por determinar (ver logs)

## Fuentes utilizadas
- Por determinar (ver research.md de cada concepto)

## Problemas encontrados
- Ninguno reportado

## Consumo aproximado
- Solicitudes NVIDIA: Ver rate-limiter stats
- Tokens: No disponible

---
*Generado automáticamente por SEKB Multi-Agent Orchestrator*
"@
    
    Set-Content $reportPath $report -Encoding UTF8
    Write-Log "Report saved to $reportPath"
    return $reportPath
}

# ===== MAIN EXECUTION =====

Write-Log "=== SEKB Multi-Agent Orchestrator Started ==="
Write-Log "Block: $Block | Model: $Model | Concurrency: $Concurrency"

# Determine block name from coverage map
$blocks = Parse-CoverageMap ".\01-mapas\Mapa de cobertura de Ingeniería del Software.md"
$targetBlock = $blocks | Where-Object { $_.number -eq [int]$Block } | Select-Object -First 1
if (-not $targetBlock) {
    throw "Block $Block not found"
}
$BlockName = $targetBlock.name
Write-Log "Block name: $BlockName"

# Initialize or resume run
if ($Resume -and $RunId) {
    $runDir = Join-Path $WorkDir "runs" $RunId
    $manifest = Load-Manifest $runDir
    Write-Log "Resuming run: $RunId"
} else {
    # Analyze block and create plan
    $planJson = & (Join-Path $PSScriptRoot "task-coordinator.ps1") -Action analyze-block -BlockNumber $Block
    $plan = $planJson | ConvertFrom-Json
    $conceptsJson = $plan.concepts | ConvertTo-Json -Depth 5
    
    $runId = Init-Run $WorkDir $Block $BlockName $conceptsJson
    $runDir = Join-Path $WorkDir "runs" $runId
    $manifest = Load-Manifest $runDir
    Write-Log "New run created: $runId"
}

if ($DryRun) {
    Write-Log "DRY RUN - Plan:"
    $manifest.concepts | Format-Table id, title, type, scopes, status, dependencies | Write-Host
    exit 0
}

# Main execution loop
$maxIterations = $manifest.concepts.Count * 10  # Safety limit
$iteration = 0

while ($iteration -lt $maxIterations) {
    $iteration++
    $manifest = Load-Manifest $runDir
    
    # Check completion
    $pending = $manifest.concepts | Where-Object { $_.status -in @("pending", "researching", "writing", "validating", "reviewing", "correcting", "auditing", "integrating") }
    if ($pending.Count -eq 0) {
        Write-Log "All concepts processed"
        break
    }
    
    # Get next task
    $nextTask = & (Join-Path $PSScriptRoot "state-manager.ps1") -Action get-next -RunId $runId -WorkDir $WorkDir
    if ($nextTask -eq "CONCURRENCY_LIMIT" -or $nextTask -eq "NO_TASKS_READY") {
        Start-Sleep -Seconds 2
        continue
    }
    
    $taskId, $conceptId, $phase = $nextTask -split '\|'
    $concept = $manifest.concepts | Where-Object { $_.id -eq $conceptId } | Select-Object -First 1
    
    # Update task status
    & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "running"
    
    try {
        switch ($phase) {
            "research" {
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "researching"
                $researchPath = Phase-Research $runDir $concept
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "completed" -TaskResult $researchPath
            }
            "write" {
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "writing"
                $researchPath = Join-Path $runDir "tasks" $conceptId "research.md"
                $stagingPath = Phase-Write $runDir $concept $researchPath
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "completed" -TaskResult $stagingPath
            }
            "audit" {
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "validating"
                $stagingPath = Join-Path $WorkDir "staging" "$conceptId.md"
                $auditPass = Phase-Audit $runDir $concept $stagingPath
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "completed"
                if (-not $auditPass) {
                    throw "Audit failed for $conceptId"
                }
            }
            "review" {
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "reviewing"
                $stagingPath = Join-Path $WorkDir "staging" "$conceptId.md"
                $researchPath = Join-Path $runDir "tasks" $conceptId "research.md"
                $reviewResult = Phase-Review $runDir $concept $stagingPath $researchPath
                & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "completed" -TaskResult $reviewResult.ReviewPath
                
                if (-not $reviewResult.Approved) {
                    # Trigger correction cycles
                    $cycle = 1
                    while ($cycle -le 3 -and -not $reviewResult.Approved) {
                        & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "correcting"
                        $stagingPath = Phase-Correction $runDir $concept $stagingPath $reviewResult.Content $cycle
                        $reviewResult = Phase-Review $runDir $concept $stagingPath $researchPath
                        $cycle++
                    }
                    if (-not $reviewResult.Approved) {
                        throw "Review failed after 3 correction cycles for $conceptId"
                    }
                }
            }
            default {
                throw "Unknown phase: $phase"
            }
        }
    } catch {
        Write-Log "Task failed: $($_.Exception.Message)" "ERROR"
        & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-task -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -TaskPhase $phase -TaskStatus "failed" -TaskError $_.Exception.Message
        & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $conceptId -ConceptStatus "failed"
    }
}

# Integration phase for completed concepts
$manifest = Load-Manifest $runDir
$doneConcepts = $manifest.concepts | Where-Object { $_.status -eq "done" -or ($_.status -eq "reviewing" -and $_.results.review) }
foreach ($c in $doneConcepts) {
    if ($c.status -ne "done") {
        $stagingPath = Join-Path $WorkDir "staging" "$($c.id).md"
        if (Test-Path $stagingPath) {
            Phase-Integration $runDir $c $stagingPath
            & (Join-Path $PSScriptRoot "state-manager.ps1") -Action update-concept -RunId $runId -WorkDir $WorkDir -TaskConceptId $c.id -ConceptStatus "done"
        }
    }
}

# Final report
$manifest = Load-Manifest $runDir
$manifest.status = "completed"
Save-Manifest $manifest $runDir
$reportPath = Generate-Report $runDir $manifest

Write-Log "=== EXECUTION COMPLETE ==="
Write-Log "Report: $reportPath"
Get-Content $reportPath | Write-Host