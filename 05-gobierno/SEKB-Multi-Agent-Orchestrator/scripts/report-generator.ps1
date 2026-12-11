<#
.SYNOPSIS
    Report Generator for SEKB Multi-Agent Orchestrator
.DESCRIPTION
    Generates a report from a run manifest.json and its evidence files.
.NOTES
    Part of the legacy PowerShell compatibility runner.
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$RunId,

    [string]$WorkDir = ".\\.sekb-work",

    [string]$OutputPath
)

$ErrorActionPreference = 'Stop'

$runDir = Join-Path (Join-Path $WorkDir 'runs') $RunId
$manifestPath = Join-Path $runDir 'manifest.json'

if (-not (Test-Path -LiteralPath $manifestPath)) {
    throw "Manifest JSON not found: $manifestPath"
}

$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
if (-not $OutputPath) {
    $OutputPath = Join-Path $runDir 'report.md'
}

$startTime = [DateTime]::Parse($manifest.timestamp)
$endTime = Get-Date
$duration = New-TimeSpan -Start $startTime -End $endTime

$concepts = @($manifest.concepts)
$total = $concepts.Count
$done = @($concepts | Where-Object { $_.status -eq 'done' }).Count
$failed = @($concepts | Where-Object { $_.status -eq 'failed' }).Count
$inProgress = @($concepts | Where-Object { $_.status -notin @('pending', 'done', 'failed') }).Count
$pending = $total - $done - $failed - $inProgress

$executionStatus = if ($failed -eq 0 -and $inProgress -eq 0 -and $pending -eq 0) {
    'COMPLETADO'
} elseif ($failed -gt 0) {
    'COMPLETADO CON ERRORES'
} else {
    'EN PROGRESO'
}

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('# SEKB — INFORME DE EJECUCIÓN')
$lines.Add('')
$lines.Add("**Bloque:** $($manifest.block_name)")
$lines.Add("**Run ID:** $($manifest.run_id)")
$lines.Add("**Estado:** $executionStatus")
$lines.Add("**Inicio:** $($manifest.timestamp)")
$lines.Add("**Fin:** $($endTime.ToString('o'))")
$lines.Add("**Duración:** $($duration.ToString('hh\\:mm\\:ss'))")
$lines.Add('')
$lines.Add('## Resumen Ejecutivo')
$lines.Add('')
$lines.Add('| Métrica | Valor |')
$lines.Add('|---------|-------|')
$lines.Add("| Conceptos detectados | $total |")
$lines.Add("| Conceptos completados | $done |")
$lines.Add("| Conceptos fallidos | $failed |")
$lines.Add("| Conceptos en progreso | $inProgress |")
$lines.Add("| Conceptos pendientes | $pending |")
$lines.Add('')
$lines.Add('## Detalle por Concepto')
$lines.Add('')
$lines.Add('| Concepto | Tipo | Estado | Review Score | Audit | Ciclos Corrección |')
$lines.Add('|----------|------|--------|--------------|-------|-------------------|')

foreach ($concept in $concepts) {
    $statusLabel = switch ($concept.status) {
        'done' { 'Completado' }
        'failed' { 'Fallido' }
        'pending' { 'Pendiente' }
        default { [string]$concept.status }
    }

    $score = '—'
    $audit = '—'
    $taskDir = Join-Path (Join-Path $runDir 'tasks') $concept.id
    $reviewPath = Join-Path $taskDir 'review.md'
    $auditPath = Join-Path $taskDir 'audit.md'

    if (Test-Path -LiteralPath $reviewPath) {
        $reviewContent = Get-Content -LiteralPath $reviewPath -Raw
        if ($reviewContent -match 'Puntuación global:\\s*(\\d+)') {
            $score = $matches[1]
        }
    }

    if (Test-Path -LiteralPath $auditPath) {
        $auditContent = Get-Content -LiteralPath $auditPath -Raw
        $audit = if ($auditContent -match '(?im)^\\s*PASS\\b') { 'PASS' } else { 'FAIL' }
    }

    $lines.Add("| $($concept.title) | $($concept.type) | $statusLabel | $score | $audit | 0 |")
}

$lines.Add('')
$lines.Add('## MOCs Actualizados')
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '../../..')).Path
$mocDir = Join-Path $repoRoot '01-mapas'
$mocFiles = Get-ChildItem -LiteralPath $mocDir -Filter 'MOC - *.md' -File -ErrorAction SilentlyContinue
if ($mocFiles) {
    foreach ($moc in $mocFiles) {
        $lines.Add("- $($moc.Name)")
    }
} else {
    $lines.Add('_No se han identificado MOCs modificados en esta ejecución._')
}

$coverageSummary = if ($done -gt 0) { "$done conceptos marcados como completados" } else { 'Sin cambios registrados' }
$lines.Add('')
$lines.Add('## Cobertura Actualizada')
$lines.Add("- Mapa de cobertura: $coverageSummary")

$lines.Add('')
$lines.Add('## Fuentes Utilizadas')
$sources = @()
foreach ($concept in $concepts) {
    $researchPath = Join-Path (Join-Path (Join-Path $runDir 'tasks') $concept.id) 'research.md'
    if (Test-Path -LiteralPath $researchPath) {
        $researchContent = Get-Content -LiteralPath $researchPath -Raw
        if ($researchContent -match '(?s)## Fuentes consultadas\\s*\\n\\|.*?\\n((?:\\|.*?\\n)+)') {
            $rows = $matches[1] -split '\\r?\\n' | Where-Object { $_ -match '^\\|' -and $_ -notmatch '^\\|[-:\\s]+\\|' }
            foreach ($row in $rows) {
                $cells = $row -split '\\|' | Where-Object { $_ -ne '' } | ForEach-Object { $_.Trim() }
                if ($cells.Count -ge 3) {
                    $sources += "$($cells[0]) ($($cells[1])) - $($cells[2])"
                }
            }
        }
    }
}
$sources = @($sources | Sort-Object -Unique)
if ($sources.Count -gt 0) {
    foreach ($source in $sources) {
        $lines.Add("- $source")
    }
} else {
    $lines.Add('_No hay fuentes registradas en los artefactos de research._')
}

$lines.Add('')
$lines.Add('## Problemas Encontrados')
$issues = @()
foreach ($concept in $concepts | Where-Object { $_.status -eq 'failed' }) {
    $taskDir = Join-Path (Join-Path $runDir 'tasks') $concept.id
    if (Test-Path -LiteralPath $taskDir) {
        foreach ($taskFile in Get-ChildItem -LiteralPath $taskDir -Filter '*.md' -File) {
            $taskContent = Get-Content -LiteralPath $taskFile.FullName -Raw
            if ($taskContent -match 'ERROR|FAIL|FAILURE|FAILED') {
                $issues += "$($concept.title): $($taskFile.Name) - revisar evidencia"
            }
        }
    }
}
if ($issues.Count -gt 0) {
    foreach ($issue in $issues) {
        $lines.Add("- $issue")
    }
} else {
    $lines.Add('_Ninguno reportado en el manifiesto._')
}

$rateLimitPath = Join-Path (Join-Path $WorkDir 'state') 'rate-limit.json'
if (Test-Path -LiteralPath $rateLimitPath) {
    $rateLimit = Get-Content -LiteralPath $rateLimitPath -Raw | ConvertFrom-Json
    $lines.Add('')
    $lines.Add('## Consumo Aproximado de Cuota NVIDIA')
    $lines.Add("- Solicitudes totales: $($rateLimit.stats.total_requests)")
    $lines.Add("- Errores 429: $($rateLimit.stats.total_429_errors)")
    $lines.Add("- Reintentos: $($rateLimit.stats.total_retries)")
    $lines.Add("- Backoff actual: $($rateLimit.stats.current_backoff)s")
    $lines.Add("- Concurrencia final: $($rateLimit.concurrency.current)/$($rateLimit.concurrency.max)")
}

$lines.Add('')
$lines.Add('## Próximos Pasos Recomendados')
if ($failed -gt 0) {
    $lines.Add("- Revisar y resolver los $failed conceptos fallidos")
    $lines.Add("- Reanudar con -Resume -RunId $($manifest.run_id) después de corregirlos")
}
if ($inProgress -gt 0 -or $pending -gt 0) {
    $lines.Add("- Continuar la ejecución: $inProgress conceptos en progreso y $pending pendientes")
}
if ($done -eq $total -and $failed -eq 0) {
    $lines.Add('- Revisar las notas integradas y autorizar la PR correspondiente')
}
$lines.Add('- Verificar los enlaces de los MOCs actualizados')
$lines.Add('- Ejecutar la auditoría completa: .\\07-auditoria\\audit.ps1')
$lines.Add('')
$lines.Add('---')
$lines.Add('*Generado automáticamente por SEKB Multi-Agent Orchestrator*')
$lines.Add("*Run ID: $($manifest.run_id) | $($endTime.ToString('yyyy-MM-dd HH:mm:ss'))*")

$report = $lines -join [Environment]::NewLine
Set-Content -LiteralPath $OutputPath -Value $report -Encoding UTF8
Write-Host "Report generated: $OutputPath"
Get-Content -LiteralPath $OutputPath | Write-Host
