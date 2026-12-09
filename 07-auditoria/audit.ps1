param(
    [string]$VaultPath=(Get-Location).Path,
    [switch]$Fix
)

$types=@('concept','principle','pattern','practice','methodology','architecture','technology','tool','standard','procedure','configuration','case-study','decision','map','source')

$files=Get-ChildItem $VaultPath -Recurse -Filter *.md
Write-Output "Notas: $($files.Count)"

$issues = @()
$fixed = 0

$sugeridos = @{
    concept = '[fundamentos]'; principle = '[arquitectura, calidad]'; pattern = '[patrones, arquitectura]';
    practice = '[metodologias, calidad]'; methodology = '[metodologias, gestion]';
    architecture = '[arquitectura, distribuidos]'; technology = '[tecnologias, lenguajes]';
    tool = '[herramientas, devops]'; standard = '[calidad, seguridad]';
    procedure = '[operaciones, devops]'; configuration = '[herramientas, calidad]';
    'case-study' = '[arquitectura, evolucion]'; decision = '[arquitectura, tecnologia]';
    map = '[fundamentos, arquitectura]'; source = '[fundamentos, arquitectura]'
}

$versionableTypes = @('technology','tool','standard','configuration','procedure','pattern','architecture','case-study','decision')

function Get-Value {
    param([string]$Content, [string]$Key)
    # Simple pattern for key: value (handles \r\n, brackets, arrays)
    # Use [^\r\n]+ to match value until end of line (handles \r\n line endings)
    if($Content -match "{0}:\s*(\[.*?\]|[^\r\n]+)" -f [regex]::Escape($Key)){
        return $matches[1]
    }
    return $null
}

function Get-Tipo {
    param([string]$Content)
    if($Content -match '(?s)^---.*?tipo:\s*([\w-]+).*?---'){
        return $matches[1]
    }
    return $null
}

function Update-Field {
    param([string]$Content, [string]$Key, [string]$Value)
    $pattern = "(?s){0}:\s*.*?(?=\s*\w+:\s*|\s*---|\Z)" -f [regex]::Escape($Key)
    if($Content -match $pattern){
        return $Content -replace $pattern, ("{0}: {1}" -f $Key, $Value)
    } else {
        return $Content -replace '(?s)^(---.*?---)', ("`$1`n{0}: {1}" -f $Key, $Value)
    }
}

function Clean-Frontmatters {
    param([string]$Content)
    $first = $true
    while($Content -match '(?s)^---.*?---'){
        if($first){
            $first = $false
            continue
        }
        $Content = $Content -replace '(?s)^---.*?---', ''
    }
    return $Content
}

foreach($file in $files){
    $path = $file.FullName
    $relPath = $path.Substring($VaultPath.Length+1)
    $isTemplate = $relPath -match '^04-plantillas\\'
    $t = Get-Content -Raw $path
    
    $tipoMatch = Get-Tipo $t
    
    # Check tipo
    if(-not $tipoMatch -or $types -notcontains $tipoMatch){
        $issues += "Sin tipo: $path"
        if($Fix){
            $inferredType = if($relPath -match '^04-plantillas\\') { 'source' } 
                          elseif($relPath -match '^01-mapas\\') { 'map' }
                          elseif($relPath -match '^03-fuentes\\') { 'source' }
                          elseif($relPath -match '^00-inicio\\') { 'map' }
                          elseif($relPath -match '^05-gobierno\\') { 'concept' }
                          elseif($relPath -match '^06-ia\\') { 'concept' }
                          elseif($relPath -match '^07-auditoria\\') { 'concept' }
                          else { 'concept' }
            
            $newContent = Update-Field $t 'tipo' $inferredType
            $newContent = Update-Field $newContent 'ambitos' '[]'
            $newContent = Update-Field $newContent 'estado' 'draft'
            $newContent = Clean-Frontmatters $newContent
            try {
                Set-Content -Path $path -Value $newContent -Encoding UTF8
                Write-Host "  [FIX] Tipo: $inferredType -> $path"
                $fixed++
            } catch {
                Write-Warning "  [ERROR] $path : $($_.Exception.Message)"
            }
        }
    }
    
    # Re-read
    $t = Get-Content -Raw $path
    $tipoMatch = Get-Tipo $t
    
    # Check ambitos (skip templates)
    if(-not $isTemplate){
        $ambitosVal = Get-Value $t 'ambitos'
        $hasAmbitos = $ambitosVal -and $ambitosVal -ne '[]' -and $ambitosVal -ne '[ ]'
        
        if(-not $hasAmbitos){
            $issues += "Ambitos vacios: $path"
            if($Fix -and $tipoMatch){
                $newAmbitos = $sugeridos[$tipoMatch]
                if(-not $newAmbitos){ $newAmbitos = '[fundamentos]' }
                $newContent = Update-Field $t 'ambitos' "$newAmbitos  # <-- revisar y ajustar"
                $newContent = Clean-Frontmatters $newContent
                try {
                    Set-Content -Path $path -Value $newContent -Encoding UTF8
                    Write-Host "  [FIX] Ambitos: $newAmbitos -> $path"
                    $fixed++
                } catch {
                    Write-Warning "  [ERROR] $path : $($_.Exception.Message)"
                }
            }
        }
    }
    
    # Re-read
    $t = Get-Content -Raw $path
    
    # Check estado
    $estadoVal = Get-Value $t 'estado'
    if(-not $estadoVal -or $estadoVal -notin @('inbox','draft','validated','deprecated')){
        $issues += "Estado invalido o faltante: $path"
        if($Fix){
            $newContent = Update-Field $t 'estado' 'draft'
            $newContent = Clean-Frontmatters $newContent
            try {
                Set-Content -Path $path -Value $newContent -Encoding UTF8
                Write-Host "  [FIX] Estado: draft -> $path"
                $fixed++
            } catch {
                Write-Warning "  [ERROR] $path : $($_.Exception.Message)"
            }
        }
    }
    
    # Re-read
    $t = Get-Content -Raw $path
    $tipoMatch = Get-Tipo $t
    
    # Check fuentes for versionable types (skip templates)
    if($tipoMatch -and $versionableTypes -contains $tipoMatch -and -not $isTemplate){
        $fuentesVal = Get-Value $t 'fuentes'
        if(-not $fuentesVal -or $fuentesVal -eq '[]'){
            $issues += "Falta fuentes (obligatorio para $tipoMatch): $path"
            if($Fix){
                $newContent = Update-Field $t 'fuentes' '[]'
                $newContent = Clean-Frontmatters $newContent
                try {
                    Set-Content -Path $path -Value $newContent -Encoding UTF8
                    Write-Host "  [FIX] Fuentes: [] -> $path"
                    $fixed++
                } catch {
                    Write-Warning "  [ERROR] $path : $($_.Exception.Message)"
                }
            }
        }
    }
}

# --- Auditoría estructural de Markdown y diagramas ---
# Estas comprobaciones son estáticas; no sustituyen la previsualización en Obsidian.
$mermaidBlocks = 0
$diagramTypes = 'flowchart|graph|sequenceDiagram|classDiagram|stateDiagram(?:-v2)?|erDiagram|journey|gantt|pie|gitGraph|mindmap|timeline|quadrantChart|xychart-beta|block-beta|packet-beta'

foreach($file in $files){
    $content = Get-Content -Raw -Encoding UTF8 $file.FullName
    $relPath = $file.FullName.Substring($VaultPath.Length+1)
    $fenceCount = [regex]::Matches($content, '(?m)^\s*```').Count
    if(($fenceCount % 2) -ne 0){ $issues += "Bloques de código Markdown sin cerrar: $relPath" }

    $lineNumber = 0
    $insideFence = $false
    foreach($line in ($content -split "\r?\n")){
        $lineNumber++
        if($line -match '^\s*```'){ $insideFence = -not $insideFence; continue }
        if(-not $insideFence -and $line -match '\[![^\]]+\]' -and $line -notmatch '^\s*>\s*\[![^\]]+\]'){
            $issues += "Callout con sintaxis incorrecta en ${relPath}:$lineNumber"
        }
    }

    $mermaidMatches = [regex]::Matches($content, '(?ms)^\s*```mermaid\s*\r?\n(.*?)^\s*```\s*
    Write-Warning "Problemas encontrados: $($issues.Count)"
    $issues | ForEach-Object { Write-Warning $_ }
} else {
    Write-Host "Todas las notas pasan validacion basica"
}

if($Fix){
    Write-Host "=== Correcciones aplicadas: $fixed ==="
})
    $mermaidOpeners = [regex]::Matches($content, '(?m)^\s*```mermaid\s*
    Write-Warning "Problemas encontrados: $($issues.Count)"
    $issues | ForEach-Object { Write-Warning $_ }
} else {
    Write-Host "Todas las notas pasan validacion basica"
}

if($Fix){
    Write-Host "=== Correcciones aplicadas: $fixed ==="
}).Count
    if($mermaidOpeners -ne $mermaidMatches.Count){ $issues += "Bloque Mermaid sin cierre o mal delimitado: $relPath" }

    foreach($match in $mermaidMatches){
        $mermaidBlocks++
        $diagram = $match.Groups[1].Value
        $firstLine = (($diagram -split "\r?\n" | Where-Object { $_.Trim() } | Select-Object -First 1) -as [string]).Trim()
        if(-not $firstLine -or $firstLine -notmatch "^(?:$diagramTypes)\b"){ $issues += "Declaración inicial Mermaid no reconocida: $relPath" }
        if([string]::IsNullOrWhiteSpace($diagram)){ $issues += "Diagrama Mermaid vacío: $relPath"; continue }

        $subgraphs = [regex]::Matches($diagram, '(?m)^\s*subgraph\b').Count
        $ends = [regex]::Matches($diagram, '(?m)^\s*end\s*
    Write-Warning "Problemas encontrados: $($issues.Count)"
    $issues | ForEach-Object { Write-Warning $_ }
} else {
    Write-Host "Todas las notas pasan validacion basica"
}

if($Fix){
    Write-Host "=== Correcciones aplicadas: $fixed ==="
}).Count
        if($subgraphs -ne $ends){ $issues += "Bloques subgraph/end desequilibrados ($subgraphs/$ends): $relPath" }

        $unsafeLabels = [regex]::Matches($diagram, '(?m)^\s*[A-Za-z_][A-Za-z0-9_]*\[(?!\()[^\]\r\n]*\([^\]\r\n]*\)[^\]\r\n]*\]')
        foreach($unsafe in $unsafeLabels){ $issues += "Etiqueta Mermaid con paréntesis sin comillas ($($unsafe.Value.Trim())): $relPath" }

        $subgraphIds = @([regex]::Matches($diagram, '(?m)^\s*subgraph\s+([A-Za-z_][A-Za-z0-9_]*)') | ForEach-Object { $_.Groups[1].Value })
        foreach($subgraphId in $subgraphIds){
            $baseId = $subgraphId -replace '_',''
            $wrongReference = [regex]::Escape($baseId)
            if($baseId -ne $subgraphId -and $diagram -match "(?m)^\s*$wrongReference\s*(?:-->|---|-.->|==>)"){
                $issues += "Conexión Mermaid usa '$baseId' pero el subgraph se llama '$subgraphId': $relPath"
            }
        }
    }
}

Write-Output "Diagramas Mermaid revisados: $mermaidBlocks"
Write-Output "Comprobaciones adicionales: fences Markdown, callouts, bloques Mermaid, subgraph/end y etiquetas con paréntesis."

if($issues.Count -gt 0){
    Write-Warning "Problemas encontrados: $($issues.Count)"
    $issues | ForEach-Object { Write-Warning $_ }
} else {
    Write-Host "Todas las notas pasan validacion basica"
}

if($Fix){
    Write-Host "=== Correcciones aplicadas: $fixed ==="
}