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

# Progress figures must match the canonical coverage map.
Assert-Contains '00-inicio/Plan de trabajo y seguimiento.md' '10/10'
Assert-Contains '00-inicio/Plan de trabajo y seguimiento.md' '1/10'
Assert-Contains '01-mapas/Mapa de cobertura de Ingeniería del Software.md' 'Modelado y diseño de software | concept | ✅'
Assert-Contains '01-mapas/Mapa de cobertura de Ingeniería del Software.md' 'Qué es arquitectura y qué decisiones incluye | concept | ✅'
Assert-Contains '01-mapas/MOC - Diseño y Construcción.md' '[[Inmutabilidad]] ✅'
Assert-Contains '01-mapas/MOC - Arquitectura.md' '[[Qué es arquitectura y qué decisiones incluye]] ✅'

# Documentation must distinguish versioned OpenCode configuration from local availability.
Assert-Contains 'README.md' 'versioned OpenCode agent definitions'
Assert-Contains 'README.es.md' 'configuraciones versionadas de agentes OpenCode'

# OpenCode primary agent configuration must remain valid JSON.
$agentConfigPath = Join-Path $root '.opencode/agents/sekb-orchestrator.json'
$agentConfig = Get-Content -LiteralPath $agentConfigPath -Raw | ConvertFrom-Json
if ($agentConfig.name -ne 'sekb-orchestrator') {
    throw 'OpenCode orchestrator configuration has an unexpected agent name.'
}

# The PowerShell implementation must use one manifest format and a valid audit path.
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/config/orchestrator.yaml' 'audit_script: "07-auditoria/audit.ps1"'
Assert-NotContains '05-gobierno/SEKB-Multi-Agent-Orchestrator/config/orchestrator.yaml' 'audit.psi'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/lib/StateManager.psm1' 'manifest.json'
Assert-Contains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/report-generator.ps1' 'manifest.json'
Assert-NotContains '05-gobierno/SEKB-Multi-Agent-Orchestrator/scripts/report-generator.ps1' 'manifest.yaml'

# Internal ISO title must match the actual note filename.
Assert-Contains '02-conocimiento/conceptos/api-y-contratos.md' '[[ISO-IEC 25010 - Calidad de sistemas y software]]'
Assert-NotContains '02-conocimiento/conceptos/api-y-contratos.md' '[[ISO/IEC 25010 - Calidad de sistemas y software]]'

Write-Output 'PASS: SEKB repository consistency checks'
