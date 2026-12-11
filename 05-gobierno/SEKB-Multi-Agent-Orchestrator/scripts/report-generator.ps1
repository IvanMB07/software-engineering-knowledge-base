<#
.SYNOPSIS
    Report Generator for SEKB Multi-Agent Orchestrator
.DESCRIPTION
    Generates detailed execution reports from run manifests.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$RunId,
    
    [string]$WorkDir = ".\.sekb-work",
    
    [string]$OutputPath
)

$ErrorActionPreference = "Stop"

$runDir = Join-Path $WorkDir "runs" $RunId
$manifestPath = Join-Path $runDir "manifest.json"

if (-not (Test-Path $manifestPath)) {
    throw "Manifest JSON not found: $manifestPath"
}

$manifest = (Get-Content $manifestPath -Raw) | ConvertFrom-Json

if (-not $OutputPath) {
    $OutputPath = Join-Path $runDir "report.md"
}

$startTime = [DateTime]::Parse($manifest.timestamp)
$endTime = Get-Date
$duration = New-TimeSpan -Start $startTime -End $endTime

$total = $manifest.concepts.Count
$done = ($manifest.concepts | Where-Object { $_.status -eq "done" }).Count
$failed = ($manifest.concepts | Where-Object { $_.status -eq "failed" }).Count
$inProgress = ($manifest.concepts | Where-Object { $_.status -notin @("pending", "done", "failed") }).Count

$executionStatus = if ($failed -eq 0 -and $inProgress -eq 0) { "COMPLETADO" } elseif ($failed -gt 0) { "COMPLETADO CON ERRORES" } else { "EN PROGRESO" }
$endTimeText = $endTime.ToString("o")
$durationText = $duration.ToString("hh\:mm\:ss")
$pending = $total - $done - $failed - $inProgress

$report = @(
    "# SEKB — INFORME DE EJECUCIÓN",
    "",
    "**Bloque:** $($manifest.block_name)",
    "**Run ID:** $($manifest.run_id)",
    "**Estado:** $executionStatus",
    "**Inicio:** $($manifest.timestamp)",
    "**Fin:** $endTimeText",
    "**Duración:** $durationText",
    "",
    "## Resumen Ejecutivo",
    "",
    "| Métrica | Valor |",
    "|---------|-------|",
    "| Conceptos detectados | $total |",
    "| Conceptos completados | $done |",
    "| Conceptos fallidos | $failed |",
    "| Conceptos en progreso | $inProgress |",
    "| Conceptos pendientes | $pending |",
    "",
    "## Detalle por Concepto",
    "",
    "| Concepto | Tipo | Estado | Review Score | Audit | Ciclos Corrección |",
    "|----------|------|--------|--------------|-------|-------------------|"
) -join [Environment]::NewLine

foreach ($c in $manifest.concepts) {
    $statusIcon = switch ($c.status) {
        "done" { "✅ Completado" }
        "failed" { "❌ Fallido" }
        "pending" { "⏳ Pendiente" }
        default { "🔄 $($c.status)" }
    }
    
    $score = "—"
    $audit = "—"
    $cycles = 0
    
    $reviewPath = Join-Path $runDir "tasks" $c.id "review.md"
    if (Test-Path $reviewPath) {
        $rc = Get-Content $reviewPath -Raw
        if ($rc -match "Puntuación global:\s*(\d+)") { $score = $matches[1] }
    }
    
    $auditPath = Join-Path $runDir "tasks" $c.id "audit.md"
    if (Test-Path $auditPath) {
        $ac = Get-Content $auditPath -Raw
        $audit = if ($ac -match "PASS") { "✅ PASS" } else { "❌ FAIL" }
    }
    
    $report += "| $($c.title) | $($c.type) | $statusIcon | $score | $audit | $cycles |`n"
}

$report += [Environment]::NewLine + [Environment]::NewLine + "## MOCs Actualizados" + [Environment]::NewLine

# Check which MOCs were modified (would need git diff or tracking)
$mocDir = ".\01-mapas"
$mocFiles = Get-ChildItem $mocDir -Filter "MOC-*.md" -ErrorAction SilentlyContinue
if ($mocFiles) {
    foreach ($moc in $mocFiles) {
        $report += "- $($moc.Name)`n"
    }
} else {
    $report += "_Por determinar (ejecutar git diff para ver cambios)_`n"
}

$coverageSummary = if ($done -gt 0) { "$done conceptos marcados como ✅" } else { "Sin cambios" }
$report += [Environment]::NewLine + [Environment]::NewLine + "## Cobertura Actualizada" + [Environment]::NewLine
$report += "- Mapa de cobertura de Ingeniería del Software.md: $coverageSummary" + [Environment]::NewLine
$report += [Environment]::NewLine + "## Fuentes Utilizadas" + [Environment]::NewLine

# Collect unique sources from all research files
$sources = @()
foreach ($c in $manifest.concepts) {
    $researchPath = Join-Path $runDir "tasks" $c.id "research.md"
    if (Test-Path $researchPath) {
        $rc = Get-Content $researchPath -Raw
        if ($rc -match '(?s)## Fuentes consultadas\s*\n\|.*?\n((?:\|.*?\n)+)') {
            $table = $matches[1]
            $rows = $table -split "`n" | Where-Object { $_ -match '^\|' -and $_ -notmatch '^\|[-:\s]+\|' }
            foreach ($row in $rows) {
                $cells = $row -split '\|' | Where-Object { $_ -ne '' } | ForEach-Object { $_.Trim() }
                if ($cells.Count -ge 3) {
                    $sources += "$($cells[0]) ($($cells[1])) - $($cells[2])"
                }
            }
        }
    }
}
$sources = $sources | Sort-Object -Unique
foreach ($s in $sources) { $report += "- $s`n" }
if ($sources.Count -eq 0) { $report += "_No hay fuentes registradas_`n" }

$report += [Environment]::NewLine + [Environment]::NewLine + "## Problemas Encontrados" + [Environment]::NewLine

$issues = @()
foreach ($c in $manifest.concepts) {
    if ($c.status -eq "failed") {
        $taskPath = Join-Path $runDir "tasks" $c.id
        $tasks = Get-ChildItem $taskPath -Filter "*.md" -ErrorAction SilentlyContinue
        foreach ($t in $tasks) {
            $tc = Get-Content $t.FullName -Raw
            if ($tc -match "ERROR|FAIL|FAILURE|FAILED") {
                $issues += "$($c.title): $($t.Name) - Ver archivo para detalles"
            }
        }
    }
}
if ($issues.Count -gt 0) {
    foreach ($i in $issues) { $report += "- $i`n" }
} else {
    $report += "_Ninguno reportado_`n"
}

# Rate limit stats
$rlPath = Join-Path $WorkDir "state" "rate-limit.json"
$rlStats = ""
if (Test-Path $rlPath) {
    $rl = Get-Content $rlPath -Raw | ConvertFrom-Json
    $rlStats = @(
        "## Consumo Aproximado de Cuota NVIDIA"
        "- Solicitudes totales: $($rl.stats.total_requests)"
        "- Errores 429: $($rl.stats.total_429_errors)"
        "- Reintentos: $($rl.stats.total_retries)"
        "- Backoff actual: $($rl.stats.current_backoff)s"
        "- Concurrencia final: $($rl.concurrency.current)/$($rl.concurrency.max)"
    ) -join [Environment]::NewLine
}

$report += [Environment]::NewLine + $rlStats + [Environment]::NewLine + [Environment]::NewLine + "## Próximos Pasos Recomendados" + [Environment]::NewLine

if ($failed -gt 0) {
    $report += "- Revisar y resolver los $failed conceptos fallidos`n"
    $report += "- Re-ejecutar con `-Resume -RunId $($manifest.run_id)` tras correcciones`n"
}
if ($inProgress -gt 0) {
    $report += "- Continuar ejecución de $inProgress conceptos en progreso`n"
}
if ($done -eq $total -and $failed -eq 0) {
    $report += "- Bloque completado. Revisar notas integradas y autorizar PR`n"
    $report += "- Considerar ampliar con case-studies o decisions relacionadas`n"
}
$report += "- Verificar enlaces en MOCs actualizados`n"
$report += "- Ejecutar auditoría completa: `.\07-auditoria\audit.ps1`"

$report += [Environment]::NewLine + "---" + [Environment]::NewLine
$report += "*Generado automáticamente por SEKB Multi-Agent Orchestrator v1.0*" + [Environment]::NewLine
$report += "*Run ID: $($manifest.run_id) | $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')*"

Set-Content $OutputPath $report -Encoding UTF8
Write-Host "Report generated: $OutputPath"
Get-Content $OutputPath | Write-Host