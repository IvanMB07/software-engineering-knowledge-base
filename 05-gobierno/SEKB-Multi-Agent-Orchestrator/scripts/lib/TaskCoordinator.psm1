<#
.SYNOPSIS
    Task Coordinator for SEKB Multi-Agent Orchestrator - Module
.DESCRIPTION
    Handles dependency resolution, topological sorting, and task scheduling.
    Analyzes block structure and creates execution plan.
    This is a MODULE - only exports functions, no execution on import.
.NOTES
    Part of SEKB Multi-Agent Orchestrator
#>

$script:TypeToFolder = @{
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

$script:ScopeSuggestions = @{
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

# Helper for null-coalescing in PS 5.1
function Coalesce {
    param($Value, $Default)
    if ($Value) { return $Value } else { return $Default }
}

function Normalize-TitleForId {
    param([string]$Title)
    # Use .NET normalization to decompose accented chars, then remove non-ASCII
    $normalized = $Title.Normalize([System.Text.NormalizationForm]::FormKD)
    $sb = New-Object System.Text.StringBuilder
    foreach ($ch in $normalized.ToCharArray()) {
        $cat = [System.Globalization.CharUnicodeInfo]::GetUnicodeCategory($ch)
        if ($cat -ne [System.Globalization.UnicodeCategory]::NonSpacingMark) {
            $sb.Append($ch) | Out-Null
        }
    }
    $ascii = $sb.ToString()
    # Convert to kebab-case lowercase
    return $ascii -replace '[^a-zA-Z0-9]+', '-' -replace '^-|-$', '' -replace '--+', '-' | ForEach-Object { $_.ToLower() }
}

function Parse-CoverageMap {
    param([string]$Path)
    # Handle encoding issues in filename - find actual file if path doesn't exist exactly
    $actualPath = $Path
    if (-not (Test-Path $Path)) {
        $dir = Split-Path $Path -Parent
        $name = Split-Path $Path -Leaf
        $files = Get-ChildItem $dir -Filter "*.md" -ErrorAction SilentlyContinue
        foreach ($f in $files) {
            if ($f.Name -like "*Mapa de cobertura*") {
                $actualPath = $f.FullName
                break
            }
        }
    }
    
    # Read with UTF-8 encoding explicitly
    $content = Get-Content $actualPath -Raw -Encoding UTF8 -ErrorAction Stop
    
    $blocks = @()
    $currentBlock = $null
    
    $lines = $content -split "`r?`n"
    foreach ($line in $lines) {
        if ($line -match '^##\s+(\d+)\.\s+(.+)$') {
            if ($currentBlock) { $blocks += $currentBlock }
            $currentBlock = [pscustomobject]@{
                number = [int]$matches[1]
                name = $matches[2].Trim()
                concepts = @()
            }
        }
        # Match with any char for status (handles corrupted emojis in file read)
        elseif ($line -match '^\|\s*(.+?)\s*\|\s*(concept|principle|pattern|practice|methodology|architecture|technology|tool|standard|procedure|configuration|case-study|decision|map|source)\s*\|\s*(.)\s*\|') {
            if ($currentBlock) {
                $title = $matches[1].Trim()
                $type = $matches[2]
                $status = $matches[3]
                
                $link = $null
                if ($line -match '\[\[(.+?)\]\]') {
                    $link = $matches[1].Trim()
                }
                
                $conceptId = Normalize-TitleForId $title
                
                $concept = [pscustomobject]@{
                    title = $title
                    type = $type
                    status = $status
                    link = $link
                    id = $conceptId
                }
                $currentBlock.concepts += $concept
            }
        }
    }
    if ($currentBlock) { $blocks += $currentBlock }
    return $blocks
}

function Check-ExistingNote {
    param([string]$Title, [string]$Type, [string]$KnowledgeBasePath, [string]$MapsPath)
    $folder = $script:TypeToFolder[$Type]
    $searchPaths = @()
    if ($folder) {
        $searchPaths += Join-Path $KnowledgeBasePath $folder
    }
    if ($Type -eq "map") { $searchPaths += $MapsPath }
    if ($Type -eq "source") { $searchPaths += "03-fuentes" }
    
    foreach ($sp in $searchPaths) {
        $resolvedPath = Resolve-Path $sp -ErrorAction SilentlyContinue
        if ($resolvedPath) {
            $files = Get-ChildItem $resolvedPath -Recurse -Filter "*.md" -ErrorAction SilentlyContinue
            foreach ($f in $files) {
                $content = Get-Content $f.FullName -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
                if ($content -and $content -match '(?m)^#\s+' + [regex]::Escape($Title) + '$') {
                    return $true
                }
            }
        }
    }
    return $false
}

function Analyze-Block {
    param([string]$BlockNumber, [string]$CoverageMapPath, [string]$KnowledgeBasePath, [string]$MapsPath)
    
    $blocks = Parse-CoverageMap $CoverageMapPath
    $block = $blocks | Where-Object { $_.number -eq [int]$BlockNumber } | Select-Object -First 1
    
    if (-not $block) {
        throw "Block $BlockNumber not found in coverage map"
    }
    
    $result = @()
    foreach ($c in $block.concepts) {
        $exists = Check-ExistingNote $c.title $c.type $KnowledgeBasePath $MapsPath
        $status = if ($exists) { "exists" } else { "pending" }
        
        $scopes = Coalesce $script:ScopeSuggestions[$c.type] @("fundamentos")
        
        $concept = [pscustomobject]@{
            id = $c.id
            title = $c.title
            type = $c.type
            scopes = $scopes
            status = $status
            dependencies = @()
            link = $c.link
        }
        $result += $concept
    }
    
    return $result
}

function Resolve-Dependencies {
    param($Concepts)
    $typeOrder = @{
        "concept" = 1; "principle" = 2; "pattern" = 3; "practice" = 4
        "methodology" = 5; "architecture" = 6; "technology" = 7; "tool" = 8
        "standard" = 9; "procedure" = 10; "configuration" = 11
        "case-study" = 12; "decision" = 13; "map" = 14; "source" = 15
    }
    
    $sorted = $Concepts | Sort-Object { Coalesce $typeOrder[$_.type] 99 }
    
    foreach ($c in $sorted) {
        $deps = @()
        $currentOrder = Coalesce $typeOrder[$c.type] 99
        foreach ($other in $sorted) {
            $otherOrder = Coalesce $typeOrder[$other.type] 99
            if ($otherOrder -lt $currentOrder) {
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
    $typeOrder = @{
        "concept" = 1; "principle" = 2; "pattern" = 3; "practice" = 4
        "methodology" = 5; "architecture" = 6; "technology" = 7; "tool" = 8
        "standard" = 9; "procedure" = 10; "configuration" = 11
        "case-study" = 12; "decision" = 13; "map" = 14; "source" = 15
    }
    
    $sorted = $Concepts | Sort-Object { Coalesce $typeOrder[$_.type] 99 }
    
    $plan = [pscustomobject]@{
        concepts = $sorted
        total = $sorted.Count
        pending = ($sorted | Where-Object { $_.status -eq "pending" }).Count
        existing = ($sorted | Where-Object { $_.status -eq "exists" }).Count
    }
    
    return $plan
}

Export-ModuleMember -Function @(
    'Parse-CoverageMap',
    'Check-ExistingNote',
    'Analyze-Block',
    'Resolve-Dependencies',
    'Create-Plan',
    'Coalesce',
    'Normalize-TitleForId'
)