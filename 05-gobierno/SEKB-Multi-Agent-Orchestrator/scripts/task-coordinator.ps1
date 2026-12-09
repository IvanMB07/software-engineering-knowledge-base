<#
.SYNOPSIS
    Task Coordinator for SEKB Multi-Agent Orchestrator
.DESCRIPTION
    Handles dependency resolution, topological sorting, and task scheduling.
    Analyzes block structure and creates execution plan.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

param(
    [string]$Action = "analyze-block",  # analyze-block, create-plan, resolve-deps
    [string]$BlockNumber,
    [string]$CoverageMapPath = ".\01-mapas\Mapa de cobertura de Ingeniería del Software.md",
    [string]$KnowledgeBasePath = ".\02-conocimiento",
    [string]$MapsPath = ".\01-mapas",
    [string]$OutputJson
)

$ErrorActionPreference = "Stop"

# Type to folder mapping
$TypeToFolder = @{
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
    "map" = ""  # maps go to 01-mapas
    "source" = ""  # sources go to 03-fuentes
}

# Scope suggestions per type (from audit.ps1)
$ScopeSuggestions = @{
    "concept" = @("fundamentos")
    "principle" = @("arquitectura", "calidad")
    "pattern" = @("patrones", "arquitectura")
    "practice" = @("metodologias", "calidad")
    "methodology" = @("metodologias", "gestion")
    "architecture" = @("arquitectura", "distribuidos")
    "technology" = @("tecnologias", "lenguajes")
    "tool" = @("herramientas", "devops")
    "standard" = @("calidad", "seguridad")
    "procedure" = @("operaciones", "devops")
    "configuration" = @("herramientas", "calidad")
    "case-study" = @("arquitectura", "evolucion")
    "decision" = @("arquitectura", "tecnologia")
    "map" = @("fundamentos", "arquitectura")
    "source" = @("fundamentos", "arquitectura")
}

function Parse-CoverageMap {
    param($Path)
    $content = Get-Content $Path -Raw
    
    $blocks = @()
    $currentBlock = $null
    
    $lines = $content -split "`r?`n"
    foreach ($line in $lines) {
        # Block header: ## 4. Arquitectura de software
        if ($line -match '^##\s+(\d+)\.\s+(.+)$') {
            if ($currentBlock) { $blocks += $currentBlock }
            $currentBlock = [pscustomobject]@{
                number = [int]$matches[1]
                name = $matches[2].Trim()
                concepts = @()
            }
        }
        # Table row: | Qué es arquitectura... | concept | ⬜ | [[Qué es arquitectura...]] |
        elseif ($line -match '^\|\s*(.+?)\s*\|\s*(concept|principle|pattern|practice|methodology|architecture|technology|tool|standard|procedure|configuration|case-study|decision|map|source)\s*\|\s*(✅|⬜|⚠️)\s*\|\s*\[\[(.+?)\]\]') {
            if ($currentBlock) {
                $title = $matches[1].Trim()
                $type = $matches[2]
                $status = $matches[3]
                $link = $matches[4].Trim()
                
                $concept = [pscustomobject]@{
                    title = $title
                    type = $type
                    status = $status
                    link = $link
                    id = $title -replace '[^a-zA-Z0-9]+', '-' -replace '^-|-$', '' -replace '--+', '-' | ForEach-Object { $_.ToLower() }
                }
                $currentBlock.concepts += $concept
            }
        }
    }
    if ($currentBlock) { $blocks += $currentBlock }
    return $blocks
}

function Check-ExistingNote {
    param($Title, $Type, $KnowledgeBasePath, $MapsPath)
    $folder = $TypeToFolder[$Type]
    $searchPaths = @()
    if ($folder) {
        $searchPaths += Join-Path $KnowledgeBasePath $folder
    }
    if ($Type -eq "map") { $searchPaths += $MapsPath }
    if ($Type -eq "source") { $searchPaths += ".\03-fuentes" }
    
    foreach ($sp in $searchPaths) {
        if (Test-Path $sp) {
            $files = Get-ChildItem $sp -Recurse -Filter "*.md"
            foreach ($f in $files) {
                $content = Get-Content $f.FullName -Raw
                if ($content -match '(?m)^#\s+' + [regex]::Escape($Title) + '$') {
                    return $true
                }
            }
        }
    }
    return $false
}

function Analyze-Block {
    param($BlockNumber, $CoverageMapPath, $KnowledgeBasePath, $MapsPath)
    
    $blocks = Parse-CoverageMap $CoverageMapPath
    $block = $blocks | Where-Object { $_.number -eq [int]$BlockNumber } | Select-Object -First 1
    
    if (-not $block) {
        throw "Block $BlockNumber not found in coverage map"
    }
    
    $result = @()
    foreach ($c in $block.concepts) {
        $exists = Check-ExistingNote $c.title $c.type $KnowledgeBasePath $MapsPath
        $status = if ($exists) { "exists" } else { "pending" }
        
        $concept = [pscustomobject]@{
            id = $c.id
            title = $c.title
            type = $c.type
            scopes = $ScopeSuggestions[$c.type] ?? @("fundamentos")
            status = $status
            dependencies = @()  # Will be resolved later
        }
        $result += $concept
    }
    
    return $result
}

function Resolve-Dependencies {
    param($Concepts)
    # Simple heuristic: concepts of type concept/principle before architecture/pattern
    # More sophisticated: analyze content for references
    $typeOrder = @{
        "concept" = 1
        "principle" = 2
        "pattern" = 3
        "practice" = 4
        "methodology" = 5
        "architecture" = 6
        "technology" = 7
        "tool" = 8
        "standard" = 9
        "procedure" = 10
        "configuration" = 11
        "case-study" = 12
        "decision" = 13
        "map" = 14
        "source" = 15
    }
    
    # Sort by type order
    $sorted = $Concepts | Sort-Object { $typeOrder[$_.type] ?? 99 }
    
    # Add basic dependencies: earlier types needed by later types
    foreach ($c in $sorted) {
        $deps = @()
        $currentOrder = $typeOrder[$c.type] ?? 99
        foreach ($other in $sorted) {
            $otherOrder = $typeOrder[$other.type] ?? 99
            if ($otherOrder -lt $currentOrder) {
                # Check if titles suggest relationship
                if ($c.title -match [regex]::Escape($other.title) -or 
                    $other.title -match [regex]::Escape($c.title)) {
                    $deps += $other.id
                }
            }
        }
        $c.dependencies = $deps
    }
    
    return $sorted
}

function Create-Plan {
    param($Concepts)
    $plan = [pscustomobject]@{
        concepts = $Concepts
        execution_order = $Concepts | Sort-Object { 
            $deps = $_.dependencies.Count
            $typeOrder = @{
                "concept" = 1; "principle" = 2; "pattern" = 3; "practice" = 4
                "methodology" = 5; "architecture" = 6; "technology" = 7; "tool" = 8
                "standard" = 9; "procedure" = 10; "configuration" = 11
                "case-study" = 12; "decision" = 13; "map" = 14; "source" = 15
            }
            $typeOrder[$_.type] ?? 99
        } | ForEach-Object { $_.id }
        phases = @("research", "write", "audit", "review")
    }
    return $plan
}

# Main dispatcher
switch ($Action) {
    "analyze-block" {
        if (-not $BlockNumber) { throw "analyze-block requires -BlockNumber" }
        $concepts = Analyze-Block $BlockNumber $CoverageMapPath $KnowledgeBasePath $MapsPath
        $conceptsWithDeps = Resolve-Dependencies $concepts
        $plan = Create-Plan $conceptsWithDeps
        $plan | ConvertTo-Json -Depth 5 | Write-Host
    }
    "create-plan" {
        # Alias for analyze-block
        $concepts = Analyze-Block $BlockNumber $CoverageMapPath $KnowledgeBasePath $MapsPath
        $conceptsWithDeps = Resolve-Dependencies $concepts
        $plan = Create-Plan $conceptsWithDeps
        $plan | ConvertTo-Json -Depth 5 | Write-Host
    }
    default {
        throw "Unknown action: $Action"
    }
}