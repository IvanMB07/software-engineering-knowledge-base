$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path

function Assert-Contains {
    param([string]$Path, [string]$Expected)
    $content = Get-Content -LiteralPath (Join-Path $root $Path) -Raw
    if (-not $content.Contains($Expected)) {
        throw "Expected text not found in ${Path}: $Expected"
    }
}

function Assert-NotContains {
    param([string]$Path, [string]$Unexpected)
    $content = Get-Content -LiteralPath (Join-Path $root $Path) -Raw
    if ($content.Contains($Unexpected)) {
        throw "Unexpected text found in ${Path}: $Unexpected"
    }
}

# Coverage is presence/integration, not editorial approval.
Assert-Contains '00-inicio/Plan de trabajo y seguimiento.md' '| **3** | Diseño y construcción de software | 🔄 En progreso | 10/10 |'
Assert-Contains '00-inicio/Plan de trabajo y seguimiento.md' '| **4** | Arquitectura de software | 🔄 En progreso | 1/10 |'
Assert-Contains 'README.md' 'all 10 of 10 topics integrated'
Assert-Contains 'README.es.md' 'tiene integrados sus 10 subtemas'

# All versioned OpenCode agent definitions must be valid JSON.
$agentFiles = Get-ChildItem (Join-Path $root '.opencode/agents') -Filter '*.json' -File
if (-not $agentFiles -or $agentFiles.Count -lt 5) {
    throw 'Expected the versioned OpenCode agent definitions were not found.'
}
foreach ($agentFile in $agentFiles) {
    $agent = Get-Content -LiteralPath $agentFile.FullName -Raw | ConvertFrom-Json
    if ([string]::IsNullOrWhiteSpace($agent.name)) {
        throw "Agent name is missing in $($agentFile.Name)"
    }
}

# Parse every PowerShell source file so broken scripts cannot hide behind static checks.
$powerShellFiles = Get-ChildItem $root -Recurse -File |
    Where-Object {
        $_.Extension -in @('.ps1', '.psm1') -and
        $_.FullName -notmatch '[\\/](?:\.git|\.sekb-work|\.obsidian|\.github|node_modules)(?:[\\/]|$)'
    }
foreach ($scriptFile in $powerShellFiles) {
    $tokens = $null
    $parseErrors = $null
    [System.Management.Automation.Language.Parser]::ParseFile($scriptFile.FullName, [ref]$tokens, [ref]$parseErrors) | Out-Null
    if ($parseErrors.Count -gt 0) {
        $details = ($parseErrors | ForEach-Object { $_.Message }) -join '; '
        throw "PowerShell parse error in $($scriptFile.FullName): $details"
    }
}

# Native OpenCode agents must share the per-run staging contract.
Assert-Contains '.opencode/agents/sekb-orchestrator.json' '.sekb-work/runs/{run_id}/staging/{id}.md'
Assert-Contains '.opencode/agents/sekb-writer.json' '.sekb-work/runs/{run_id}/staging/{concept-id}.md'
Assert-Contains '.opencode/agents/sekb-writer.json' '.sekb-work/runs/**/staging/**'
Assert-Contains '.opencode/agents/sekb-reviewer.json' '.sekb-work/runs/{run_id}/staging/{concept-id}.md'
Assert-Contains '.opencode/agents/sekb-auditor.json' '.sekb-work/runs/{run_id}/staging/{concept-id}.md'
Assert-Contains '.opencode/agents/sekb-auditor.json' '-VaultPath .sekb-work/runs/{run_id}/staging'

# The PowerShell compatibility runner and its independent report generator use JSON.
$stateManager = '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/state-manager.ps1'
Assert-Contains $stateManager 'manifest.json'
Assert-NotContains $stateManager 'manifest.yaml'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/lib/StateManager.psm1' 'manifest.json'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/report-generator.ps1' 'manifest.json'
Assert-NotContains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/report-generator.ps1' 'manifest.yaml'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/docs/guia-uso.md' 'Implementación heredada (PowerShell)'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/docs/guia-uso.md' 'secuencial'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/docs/arquitectura.md' 'no implementa una fase independiente'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/Esquema de trazabilidad de ejecuciones.md' '.sekb-work/'

# Internal ISO standard wikilinks must match the source-note filenames.
$markdownFiles = Get-ChildItem $root -Recurse -Filter '*.md' -File |
    Where-Object { $_.FullName -notmatch '[\\/](?:\.git|\.sekb-work|\.obsidian|\.github|node_modules)(?:[\\/]|$)' }
foreach ($markdownFile in $markdownFiles) {
    $markdown = Get-Content -LiteralPath $markdownFile.FullName -Raw
    if ($markdown -match '\[\[ISO/IEC (?:25010|12207|14764)') {
        $relative = $markdownFile.FullName.Substring($root.Length + 1)
        throw "Broken ISO wikilink prefix found in $relative"
    }
}
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' '# ISO/IEC 25010'
Assert-Contains '03-fuentes/ISO-IEC 12207 - Ciclo de vida del software.md' '# ISO/IEC 12207'
Assert-Contains '03-fuentes/ISO-IEC 14764 - Ingenieria de software - Mantenimiento de software.md' '# ISO/IEC 14764'

# Regression test: audit.ps1 must inspect Markdown files located directly in
# a staging directory under .sekb-work instead of filtering the entire path.
$fixture = Join-Path (Join-Path $root '.sekb-work') ('ci-staging-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $fixture -Force | Out-Null
try {
    $sample = @'
---
tipo: concept
ambitos: [fundamentos]
estado: draft
fuentes: []
---

# Staging smoke test
'@
    Set-Content -LiteralPath (Join-Path $fixture 'staging-smoke-test.md') -Value $sample -Encoding UTF8
    $auditScript = Join-Path $root '07-auditoria/audit.ps1'
    $auditOutput = & pwsh -NoProfile -File $auditScript -VaultPath $fixture 2>&1 | Out-String
    $auditExitCode = $LASTEXITCODE
    if ($auditExitCode -ne 0) {
        throw "Staging audit smoke test failed (exit $auditExitCode): $auditOutput"
    }
    if ($auditOutput -notmatch 'Notas:\s*1') {
        throw "Staging audit did not process the root-level fixture note: $auditOutput"
    }
}
finally {
    Remove-Item -LiteralPath $fixture -Recurse -Force -ErrorAction SilentlyContinue
}


    # Exercise the PowerShell manifest writer and the independent report generator.
    $manifestFixture = Join-Path (Join-Path $root '.sekb-work') ('ci-manifest-' + [guid]::NewGuid().ToString('N'))
    $workDir = Join-Path $manifestFixture 'work'
    try {
    $conceptsJson = '[{"id":"ci-concept","title":"CI smoke test","type":"concept","scopes":["fundamentos"],"dependencies":[]}]'
    $stateManagerScript = Join-Path $root '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/state-manager.ps1'
    $initOutput = & pwsh -NoProfile -File $stateManagerScript -Action init -Block '99' -BlockName 'CI Smoke' -ConceptsJson $conceptsJson -WorkDir $workDir 2>&1 | Out-String
    $initExitCode = $LASTEXITCODE
    if ($initExitCode -ne 0) {
        throw "PowerShell state manager smoke test failed (exit $initExitCode): $initOutput"
    }
    $runId = ($initOutput -split "\r?\n" | Where-Object { $_ -match '^RUN-' } | Select-Object -Last 1).Trim().Split(' ')[0]
    if ([string]::IsNullOrWhiteSpace($runId)) {
        throw "State manager did not return a run identifier: $initOutput"
    }
    $runDir = Join-Path (Join-Path $workDir 'runs') $runId
    $manifestPath = Join-Path $runDir 'manifest.json'
    if (-not (Test-Path -LiteralPath $manifestPath)) {
        throw "State manager did not create manifest.json at $manifestPath"
    }
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
    if ($manifest.run_id -ne $runId -or $manifest.concepts.Count -ne 1) {
        throw 'Generated manifest.json does not contain the expected run and concept.'
    }

    $reportGeneratorScript = Join-Path $root '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/report-generator.ps1'
    $reportOutput = & pwsh -NoProfile -File $reportGeneratorScript -RunId $runId -WorkDir $workDir 2>&1 | Out-String
    $reportExitCode = $LASTEXITCODE
    if ($reportExitCode -ne 0) {
        throw "Independent report generator smoke test failed (exit $reportExitCode): $reportOutput"
    }
    if (-not (Test-Path -LiteralPath (Join-Path $runDir 'report.md'))) {
        throw 'Report generator did not create report.md from manifest.json.'
    }

    }
    finally {
        Remove-Item -LiteralPath $manifestFixture -Recurse -Force -ErrorAction SilentlyContinue
    }

Write-Output 'PASS: SEKB repository consistency checks'
