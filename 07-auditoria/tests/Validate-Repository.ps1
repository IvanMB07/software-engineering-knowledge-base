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
Assert-Contains '00-inicio/Plan de trabajo y seguimiento.md' '| **4** | Arquitectura de software | 🔄 En progreso | 10/10 |'
Assert-Contains 'README.md' 'Block 4 (Software architecture) has all 10 of 10 topics documented and linked'
Assert-Contains 'README.es.md' 'tiene documentados y enlazados sus 10 subtemas'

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

# ISO source-note existence and exact internal link resolution are covered by the
# generic wikilink resolver below for the selected notes and source records.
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


# Audit the complete Block 4 set from a run-scoped staging directory.
$block4Run = Join-Path (Join-Path $root '.sekb-work/runs') ('ci-block4-' + [guid]::NewGuid().ToString('N'))
$block4Staging = Join-Path $block4Run 'staging'
New-Item -ItemType Directory -Path $block4Staging -Force | Out-Null
try {
    $block4StagingPaths = @(
        '02-conocimiento/conceptos/Qué es arquitectura y qué decisiones incluye.md'
        '02-conocimiento/conceptos/Atributos de calidad y trade-offs.md'
        '02-conocimiento/conceptos/Límites, módulos y dependencias.md'
        '02-conocimiento/arquitecturas/Arquitecturas en capas, hexagonal y limpia.md'
        '02-conocimiento/arquitecturas/Monolitos y sistemas distribuidos.md'
        '02-conocimiento/arquitecturas/Microservicios.md'
        '02-conocimiento/patrones/Comunicación síncrona y asíncrona.md'
        '02-conocimiento/patrones/Eventos y mensajería.md'
        '02-conocimiento/arquitecturas/Resiliencia y tolerancia a fallos.md'
        '02-conocimiento/conceptos/Decisiones arquitectónicas y ADR.md'
    )
    foreach ($relativeNote in $block4StagingPaths) {
        $sourceNote = Join-Path $root $relativeNote
        $stagedNote = Join-Path $block4Staging ([System.IO.Path]::GetFileName($relativeNote))
        if (-not (Test-Path -LiteralPath $sourceNote)) {
            throw "Block 4 source note missing before staging: $sourceNote"
        }
        Copy-Item -LiteralPath $sourceNote -Destination $stagedNote -Force -ErrorAction Stop
        if (-not (Test-Path -LiteralPath $stagedNote)) {
            throw "Block 4 note was not copied to staging: $stagedNote"
        }
    }
    $stagedBlock4Files = @(Get-ChildItem -LiteralPath $block4Staging -Filter '*.md' -File)
    if ($stagedBlock4Files.Count -ne 10) {
        throw "Expected ten Block 4 staging files, found $($stagedBlock4Files.Count) in $block4Staging"
    }
    $auditScript = Join-Path $root '07-auditoria/audit.ps1'
    $block4AuditOutput = & pwsh -NoProfile -File $auditScript -VaultPath $block4Staging 2>&1 | Out-String
    $block4AuditExitCode = $LASTEXITCODE
    if ($block4AuditExitCode -ne 0) {
        throw "Block 4 staging audit failed (exit $block4AuditExitCode): $block4AuditOutput"
    }
    if ($block4AuditOutput -notmatch 'Notas:\s*10') {
        throw "Block 4 staging audit did not process all ten notes: $block4AuditOutput"
    }
}
finally {
    Remove-Item -LiteralPath $block4Run -Recurse -Force -ErrorAction SilentlyContinue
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


# Block 4 completeness, classification and navigation.
$block4Notes = [ordered]@{
    '02-conocimiento/conceptos/Qué es arquitectura y qué decisiones incluye.md' = 'concept'
    '02-conocimiento/conceptos/Atributos de calidad y trade-offs.md' = 'concept'
    '02-conocimiento/conceptos/Límites, módulos y dependencias.md' = 'concept'
    '02-conocimiento/arquitecturas/Arquitecturas en capas, hexagonal y limpia.md' = 'architecture'
    '02-conocimiento/arquitecturas/Monolitos y sistemas distribuidos.md' = 'architecture'
    '02-conocimiento/arquitecturas/Microservicios.md' = 'architecture'
    '02-conocimiento/patrones/Comunicación síncrona y asíncrona.md' = 'pattern'
    '02-conocimiento/patrones/Eventos y mensajería.md' = 'pattern'
    '02-conocimiento/arquitecturas/Resiliencia y tolerancia a fallos.md' = 'architecture'
    '02-conocimiento/conceptos/Decisiones arquitectónicas y ADR.md' = 'concept'
}
$mocPath = '01-mapas/MOC - Arquitectura.md'
$coveragePath = '01-mapas/Mapa de cobertura de Ingeniería del Software.md'
$mocContent = Get-Content -LiteralPath (Join-Path $root $mocPath) -Raw
$coverageContent = Get-Content -LiteralPath (Join-Path $root $coveragePath) -Raw
$block3Paths = @(
    '02-conocimiento/conceptos/Modelado y diseño de software.md',
    '02-conocimiento/conceptos/Diseño orientado a objetos y otros paradigmas.md',
    '02-conocimiento/conceptos/API y contratos.md',
    '02-conocimiento/practicas/Manejo de errores.md',
    '02-conocimiento/conceptos/Estado y concurrencia.md',
    '02-conocimiento/conceptos/inmutabilidad.md',
    '02-conocimiento/patrones/Patrones de diseño.md',
    '02-conocimiento/conceptos/Principios de diseño.md',
    '02-conocimiento/practicas/Legibilidad y mantenibilidad del código.md',
    '02-conocimiento/practicas/Refactorización.md'
)
$linkCheckPaths = @($mocPath, $coveragePath, '01-mapas/MOC - Diseño y Construcción.md') + $block3Paths
$linkCheckPaths += '02-conocimiento/practicas/Métricas de flujo y resultados.md'
foreach ($entry in $block4Notes.GetEnumerator()) {
    $fullPath = Join-Path $root $entry.Key
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Block 4 note is missing: $($entry.Key)"
    }
    $note = Get-Content -LiteralPath $fullPath -Raw
    if ($note -notmatch ('(?m)^tipo:\s*' + [regex]::Escape($entry.Value) + '\s*$')) {
        throw "Unexpected note type for $($entry.Key); expected $($entry.Value)"
    }
    if ($note -notmatch '(?m)^estado:\s*draft\s*$') {
        throw "New Block 4 notes must remain draft until editorial validation: $($entry.Key)"
    }
    if ($entry.Value -in @('architecture', 'pattern') -and $note -notmatch '(?m)^fuentes:\s*\r?\n\s+-') {
        throw "Versionable Block 4 note has no source references: $($entry.Key)"
    }
    if ($note -notmatch '(?m)^# (.+)$') {
        throw "Block 4 note has no H1 title: $($entry.Key)"
    }
    $title = $matches[1].Trim()
    if (-not ($mocContent.Contains("[[$title]]") -or $mocContent.Contains("|$title]]"))) {
        throw "Architecture MOC does not link Block 4 note: $title"
    }
    if (-not ($coverageContent.Contains("[[$title]]") -or $coverageContent.Contains("|$title]]"))) {
        throw "Coverage map does not link Block 4 note: $title"
    }
    $linkCheckPaths += $entry.Key
}

# Check internal wikilinks in Block 4 notes, source records and the cross-block
# notes/MOCs updated for this release. Anchors are checked at file level here.
$sourcePaths = @(
    '03-fuentes/ISO-IEC-IEEE 42010-2022 - Descripcion de arquitectura.md',
    '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md',
    '03-fuentes/Microsoft Learn - Architecture styles.md',
    '03-fuentes/Cockburn - Hexagonal Architecture.md',
    '03-fuentes/Martin - The Clean Architecture.md',
    '03-fuentes/Microsoft Learn - Microservices architecture.md',
    '03-fuentes/Microsoft Learn - Asynchronous messaging options.md',
    '03-fuentes/RFC 9110 - HTTP Semantics.md',
    '03-fuentes/AWS Well-Architected - Reliability Pillar.md',
    '03-fuentes/Nygard - Documenting Architecture Decisions.md'
)
$linkCheckPaths += $sourcePaths
# Verify backlinks from adjacent blocks without auditing unrelated legacy links.
Assert-Contains '02-conocimiento/conceptos/Sistemas, componentes e interfaces.md' '[[Límites, módulos y dependencias]]'
Assert-Contains '02-conocimiento/conceptos/Abstracción, modularidad y separación de responsabilidades.md' '[[Límites, módulos y dependencias]]'
Assert-Contains '02-conocimiento/conceptos/Cohesión y acoplamiento.md' '[[Límites, módulos y dependencias]]'
Assert-Contains '02-conocimiento/conceptos/API y contratos.md' '[[Comunicación síncrona y asíncrona]]'
Assert-Contains '02-conocimiento/conceptos/Estado y concurrencia.md' '[[Resiliencia y tolerancia a fallos]]'
Assert-Contains '02-conocimiento/practicas/Manejo de errores.md' '[[Resiliencia y tolerancia a fallos]]'
Assert-Contains '02-conocimiento/practicas/Refactorización.md' '[[Decisiones arquitectónicas y ADR]]'
Assert-Contains '02-conocimiento/conceptos/Deuda técnica.md' '[[Decisiones arquitectónicas y ADR]]'
Assert-Contains '02-conocimiento/conceptos/Evolución y mantenimiento del software.md' '[[Decisiones arquitectónicas y ADR]]'
Assert-Contains '02-conocimiento/conceptos/Principios de diseño.md' '[[Límites, módulos y dependencias]]'
$allMarkdown = Get-ChildItem $root -Recurse -Filter '*.md' -File |
    Where-Object { $_.FullName -notmatch '[\\/](?:\.git|\.sekb-work|\.obsidian|\.github|node_modules)(?:[\\/]|$)' }
# Validate the complete vault graph, not only the notes changed in this audit.
$linkCheckPaths += $allMarkdown | ForEach-Object { $_.FullName.Substring($root.Length + 1) }

# Validate UTF-8 hygiene and controlled domains across the complete Markdown vault.
$allowedScopes = @(
    'fundamentos','requisitos','analisis','diseno','arquitectura','programacion',
    'patrones','datos','bases-de-datos','apis','integracion','testing','calidad',
    'seguridad','rendimiento','observabilidad','devops','cloud','infraestructura',
    'metodologias','gestion','producto','ux','mantenimiento','evolucion',
    'documentacion','herramientas','lenguajes','web','movil','distribuidos','ia'
)
$encodingErrors = [System.Collections.Generic.List[string]]::new()
$metadataErrors = [System.Collections.Generic.List[string]]::new()
foreach ($markdownFile in $allMarkdown) {
    $bytes = [System.IO.File]::ReadAllBytes($markdownFile.FullName)
    $relative = $markdownFile.FullName.Substring($root.Length + 1)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        $encodingErrors.Add("UTF-8 BOM found: $relative")
    }
    $fileText = [System.IO.File]::ReadAllText($markdownFile.FullName, [System.Text.Encoding]::UTF8).TrimStart([char]0xFEFF)
    if ($fileText -match '(?:Ã[\u0080-\u00FF]|Â[\u0080-\u00FF]|â€|ï»¿|�)') {
        $encodingErrors.Add("Possible mojibake found: $relative")
    }
    $frontmatterMatch = [regex]::Match($fileText, '(?s)^---\s*\r?\n(.*?)\r?\n---')
    if (-not $frontmatterMatch.Success) { continue }
    $frontmatter = $frontmatterMatch.Groups[1].Value
    $scopeValues = [System.Collections.Generic.List[string]]::new()
    if ($frontmatter -match '(?m)^ambitos:\s*\[(.*?)\]\s*$') {
        foreach ($scope in ($matches[1] -split ',')) {
            $value = $scope.Trim().Trim([char]34).Trim([char]39)
            if (-not [string]::IsNullOrWhiteSpace($value)) { $scopeValues.Add($value) }
        }
    } elseif ($frontmatter -match '(?m)^ambitos:\s*$') {
        $insideScopes = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^ambitos:\s*$') { $insideScopes = $true; continue }
            if ($insideScopes -and $line -match '^\s+-\s*(.+?)\s*$') {
                $scopeValues.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideScopes -and $line -notmatch '^\s') { $insideScopes = $false }
        }
    }
    foreach ($scope in $scopeValues) {
        if ($scope -notin $allowedScopes) {
            $metadataErrors.Add("Unknown ambito '$scope': $relative")
        }
    }
}
if ($encodingErrors.Count -gt 0) {
    $encodingErrors | ForEach-Object { Write-Output ("ENCODING_ERROR" + [char]9 + $_) }
    throw "Encoding validation found $($encodingErrors.Count) issue(s)."
}
if ($metadataErrors.Count -gt 0) {
    $metadataErrors | ForEach-Object { Write-Output ("METADATA_ERROR" + [char]9 + $_) }
    throw "Controlled vocabulary validation found $($metadataErrors.Count) issue(s)."
}

$linkErrors = [System.Collections.Generic.List[string]]::new()

function Get-NormalizedNoteKey {
    param([string]$Name)
    # Remove only a Markdown suffix. Path.GetFileNameWithoutExtension would
    # truncate legitimate titles containing periods (for example "Rev. 2").
    $stem = ([string]$Name).Trim()
    if ($stem.EndsWith('.md', [System.StringComparison]::OrdinalIgnoreCase)) {
        $stem = $stem.Substring(0, $stem.Length - 3)
    }
    $stem = $stem.Normalize([Text.NormalizationForm]::FormD)
    $builder = [System.Text.StringBuilder]::new()
    foreach ($character in $stem.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    $normalized = ([regex]::Replace($builder.ToString().ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-')
    # Spanish conjunctions are often omitted in human-authored Obsidian slugs.
    return ([regex]::Replace($normalized, '-y-', '-'))
}

# Index note basenames, frontmatter titles, aliases and H1 headings as valid targets.
$noteAliasIndex = @{}
foreach ($markdownFile in $allMarkdown) {
    $aliases = [System.Collections.Generic.List[string]]::new()
    $aliases.Add($markdownFile.BaseName)
    $noteContent = Get-Content -LiteralPath $markdownFile.FullName -Raw

    # Frontmatter title fields used by SEKB source records.
    if ($noteContent -match '(?m)^titulo:\s*(.+?)\s*$') {
        $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
    }
    # Obsidian aliases: support both inline arrays and YAML block lists.
    if ($noteContent -match '(?ms)^---\s*\r?\n(.*?)\r?\n---') {
        $frontmatter = $matches[1]
        if ($frontmatter -match '(?m)^aliases:\s*\[(.*?)\]\s*$') {
            foreach ($alias in [regex]::Matches($matches[1], '(["''])(.*?)\1|([^,]+)')) {
                $value = if ($alias.Groups[2].Success) { $alias.Groups[2].Value } else { $alias.Groups[3].Value }
                if (-not [string]::IsNullOrWhiteSpace($value)) { $aliases.Add($value.Trim()) }
            }
        }
        $insideAliases = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^aliases:\s*$') { $insideAliases = $true; continue }
            if ($insideAliases -and $line -match '^\s+-\s*(.+?)\s*$') {
                $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideAliases -and $line -notmatch '^\s') { $insideAliases = $false }
        }
    }
    if ($noteContent -match '(?m)^#\s+(.+?)\s*$') {
        $aliases.Add($matches[1].Trim())
    }

    foreach ($aliasValue in ($aliases | Select-Object -Unique)) {
        $key = Get-NormalizedNoteKey $aliasValue
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        if (-not $noteAliasIndex.ContainsKey($key)) {
            $noteAliasIndex[$key] = [System.Collections.Generic.List[System.IO.FileInfo]]::new()
        }
        $existingPaths = @($noteAliasIndex[$key] | ForEach-Object { $_.FullName })
        if ($markdownFile.FullName -notin $existingPaths) {
            $noteAliasIndex[$key].Add($markdownFile)
        }
    }
}
foreach ($relativePath in ($linkCheckPaths | Select-Object -Unique)) {
    $sourcePath = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Link-check source file is missing: $relativePath"
    }
    $text = Get-Content -LiteralPath $sourcePath -Raw
    if ($relativePath -eq $coveragePath) {
        $block3Start = $text.IndexOf('## 3. Diseño y construcción de software')
        $block4Start = $text.IndexOf('## 4. Arquitectura de software')
        $block5Start = $text.IndexOf('## 5. Datos y persistencia')
        if ($block3Start -lt 0 -or $block4Start -lt 0 -or $block5Start -lt 0) {
            throw 'Coverage map does not contain bounded Block 3 and Block 4 sections.'
        }
        $block3Text = $text.Substring($block3Start, $block4Start - $block3Start)
        $block4Text = $text.Substring($block4Start, $block5Start - $block4Start)
        $text = $block3Text + "`n" + $block4Text
    }
    # Ignore literal wikilink examples inside fenced and inline code.
    $fence = [char]96
    $fenceToken = [string]::new($fence, 3)
    $fencePattern = '(?ms)^\s*' + [regex]::Escape($fenceToken) + '[^\r\n]*\r?\n.*?^\s*' + [regex]::Escape($fenceToken) + '\s*$'
    $text = [regex]::Replace($text, $fencePattern, '')
    $inlineCodePattern = '(?<!`)' + [regex]::Escape([string]$fence) + '[^`\r\n]+' + [regex]::Escape([string]$fence) + '(?!`)'
    $text = [regex]::Replace($text, $inlineCodePattern, ' ')
    foreach ($match in [regex]::Matches($text, '\[\[([^\]]+)\]\]')) {
        $linkTarget = ($match.Groups[1].Value -split '\|')[0].Trim()
        # A link beginning with # is a valid heading reference in the current note.
        if ($linkTarget.StartsWith('#')) { continue }
        $target = ($linkTarget -split '#')[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -eq '...') {
            $linkErrors.Add("Empty or placeholder wikilink found in $relativePath : [[$linkTarget]]")
        }
        $candidate = $target -replace '/', [System.IO.Path]::DirectorySeparatorChar
        if ($candidate -notmatch '(?i)\.md$') { $candidate += '.md' }
        $candidatePath = Join-Path $root $candidate
        if (Test-Path -LiteralPath $candidatePath) { continue }
        $baseName = [System.IO.Path]::GetFileName($candidate)
        $matchesByName = @($allMarkdown | Where-Object { $_.Name -ieq $baseName })
        if ($matchesByName.Count -eq 0) {
            $normalizedTarget = Get-NormalizedNoteKey $target
            if ($noteAliasIndex.ContainsKey($normalizedTarget)) {
                $matchesByName = @($noteAliasIndex[$normalizedTarget] | Sort-Object FullName -Unique)
            }
        }
        if ($matchesByName.Count -eq 0) {
            $linkErrors.Add("Broken wikilink in $relativePath : [[$target]]")
        }
        if ($matchesByName.Count -gt 1) {
            $linkErrors.Add("Ambiguous wikilink in $relativePath : [[$target]]")
        }
    }
}

if ($linkErrors.Count -gt 0) {
    Write-Output "WIKILINK_ERRORS_BEGIN"
    foreach ($linkError in $linkErrors) {
        Write-Output ("WIKILINK_ERROR" + [char]9 + $linkError)
    }
    Write-Output "WIKILINK_ERRORS_END"
    throw "Wikilink validation found $($linkErrors.Count) issue(s). See WIKILINK_ERROR entries above."
}

# The 2011 product quality model is historical; the current source is 2023.
Assert-Contains '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md' 'nueve características'
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' 'figura como retirada'

Write-Output 'PASS: SEKB repository consistency checks'
) {
        foreach ($scope in ($matches[1] -split ',')) {
            $value = $scope.Trim().Trim([char]34).Trim([char]39)
            if (-not [string]::IsNullOrWhiteSpace($value)) { $scopeValues.Add($value) }
        }
    } elseif ($frontmatter -match '(?m)^ambitos:\s*$linkErrors = [System.Collections.Generic.List[string]]::new()

function Get-NormalizedNoteKey {
    param([string]$Name)
    # Remove only a Markdown suffix. Path.GetFileNameWithoutExtension would
    # truncate legitimate titles containing periods (for example "Rev. 2").
    $stem = ([string]$Name).Trim()
    if ($stem.EndsWith('.md', [System.StringComparison]::OrdinalIgnoreCase)) {
        $stem = $stem.Substring(0, $stem.Length - 3)
    }
    $stem = $stem.Normalize([Text.NormalizationForm]::FormD)
    $builder = [System.Text.StringBuilder]::new()
    foreach ($character in $stem.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    $normalized = ([regex]::Replace($builder.ToString().ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-')
    # Spanish conjunctions are often omitted in human-authored Obsidian slugs.
    return ([regex]::Replace($normalized, '-y-', '-'))
}

# Index note basenames, frontmatter titles, aliases and H1 headings as valid targets.
$noteAliasIndex = @{}
foreach ($markdownFile in $allMarkdown) {
    $aliases = [System.Collections.Generic.List[string]]::new()
    $aliases.Add($markdownFile.BaseName)
    $noteContent = Get-Content -LiteralPath $markdownFile.FullName -Raw

    # Frontmatter title fields used by SEKB source records.
    if ($noteContent -match '(?m)^titulo:\s*(.+?)\s*$') {
        $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
    }
    # Obsidian aliases: support both inline arrays and YAML block lists.
    if ($noteContent -match '(?ms)^---\s*\r?\n(.*?)\r?\n---') {
        $frontmatter = $matches[1]
        if ($frontmatter -match '(?m)^aliases:\s*\[(.*?)\]\s*$') {
            foreach ($alias in [regex]::Matches($matches[1], '(["''])(.*?)\1|([^,]+)')) {
                $value = if ($alias.Groups[2].Success) { $alias.Groups[2].Value } else { $alias.Groups[3].Value }
                if (-not [string]::IsNullOrWhiteSpace($value)) { $aliases.Add($value.Trim()) }
            }
        }
        $insideAliases = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^aliases:\s*$') { $insideAliases = $true; continue }
            if ($insideAliases -and $line -match '^\s+-\s*(.+?)\s*$') {
                $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideAliases -and $line -notmatch '^\s') { $insideAliases = $false }
        }
    }
    if ($noteContent -match '(?m)^#\s+(.+?)\s*$') {
        $aliases.Add($matches[1].Trim())
    }

    foreach ($aliasValue in ($aliases | Select-Object -Unique)) {
        $key = Get-NormalizedNoteKey $aliasValue
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        if (-not $noteAliasIndex.ContainsKey($key)) {
            $noteAliasIndex[$key] = [System.Collections.Generic.List[System.IO.FileInfo]]::new()
        }
        $existingPaths = @($noteAliasIndex[$key] | ForEach-Object { $_.FullName })
        if ($markdownFile.FullName -notin $existingPaths) {
            $noteAliasIndex[$key].Add($markdownFile)
        }
    }
}
foreach ($relativePath in ($linkCheckPaths | Select-Object -Unique)) {
    $sourcePath = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Link-check source file is missing: $relativePath"
    }
    $text = Get-Content -LiteralPath $sourcePath -Raw
    if ($relativePath -eq $coveragePath) {
        $block3Start = $text.IndexOf('## 3. Diseño y construcción de software')
        $block4Start = $text.IndexOf('## 4. Arquitectura de software')
        $block5Start = $text.IndexOf('## 5. Datos y persistencia')
        if ($block3Start -lt 0 -or $block4Start -lt 0 -or $block5Start -lt 0) {
            throw 'Coverage map does not contain bounded Block 3 and Block 4 sections.'
        }
        $block3Text = $text.Substring($block3Start, $block4Start - $block3Start)
        $block4Text = $text.Substring($block4Start, $block5Start - $block4Start)
        $text = $block3Text + "`n" + $block4Text
    }
    # Ignore literal wikilink examples inside fenced and inline code.
    $fence = [char]96
    $fenceToken = [string]::new($fence, 3)
    $fencePattern = '(?ms)^\s*' + [regex]::Escape($fenceToken) + '[^\r\n]*\r?\n.*?^\s*' + [regex]::Escape($fenceToken) + '\s*$'
    $text = [regex]::Replace($text, $fencePattern, '')
    $inlineCodePattern = '(?<!`)' + [regex]::Escape([string]$fence) + '[^`\r\n]+' + [regex]::Escape([string]$fence) + '(?!`)'
    $text = [regex]::Replace($text, $inlineCodePattern, ' ')
    foreach ($match in [regex]::Matches($text, '\[\[([^\]]+)\]\]')) {
        $linkTarget = ($match.Groups[1].Value -split '\|')[0].Trim()
        # A link beginning with # is a valid heading reference in the current note.
        if ($linkTarget.StartsWith('#')) { continue }
        $target = ($linkTarget -split '#')[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -eq '...') {
            $linkErrors.Add("Empty or placeholder wikilink found in $relativePath : [[$linkTarget]]")
        }
        $candidate = $target -replace '/', [System.IO.Path]::DirectorySeparatorChar
        if ($candidate -notmatch '(?i)\.md$') { $candidate += '.md' }
        $candidatePath = Join-Path $root $candidate
        if (Test-Path -LiteralPath $candidatePath) { continue }
        $baseName = [System.IO.Path]::GetFileName($candidate)
        $matchesByName = @($allMarkdown | Where-Object { $_.Name -ieq $baseName })
        if ($matchesByName.Count -eq 0) {
            $normalizedTarget = Get-NormalizedNoteKey $target
            if ($noteAliasIndex.ContainsKey($normalizedTarget)) {
                $matchesByName = @($noteAliasIndex[$normalizedTarget] | Sort-Object FullName -Unique)
            }
        }
        if ($matchesByName.Count -eq 0) {
            $linkErrors.Add("Broken wikilink in $relativePath : [[$target]]")
        }
        if ($matchesByName.Count -gt 1) {
            $linkErrors.Add("Ambiguous wikilink in $relativePath : [[$target]]")
        }
    }
}

if ($linkErrors.Count -gt 0) {
    Write-Output "WIKILINK_ERRORS_BEGIN"
    foreach ($linkError in $linkErrors) {
        Write-Output ("WIKILINK_ERROR" + [char]9 + $linkError)
    }
    Write-Output "WIKILINK_ERRORS_END"
    throw "Wikilink validation found $($linkErrors.Count) issue(s). See WIKILINK_ERROR entries above."
}

# The 2011 product quality model is historical; the current source is 2023.
Assert-Contains '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md' 'nueve características'
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' 'figura como retirada'

Write-Output 'PASS: SEKB repository consistency checks'
) {
        $insideScopes = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^ambitos:\s*$linkErrors = [System.Collections.Generic.List[string]]::new()

function Get-NormalizedNoteKey {
    param([string]$Name)
    # Remove only a Markdown suffix. Path.GetFileNameWithoutExtension would
    # truncate legitimate titles containing periods (for example "Rev. 2").
    $stem = ([string]$Name).Trim()
    if ($stem.EndsWith('.md', [System.StringComparison]::OrdinalIgnoreCase)) {
        $stem = $stem.Substring(0, $stem.Length - 3)
    }
    $stem = $stem.Normalize([Text.NormalizationForm]::FormD)
    $builder = [System.Text.StringBuilder]::new()
    foreach ($character in $stem.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    $normalized = ([regex]::Replace($builder.ToString().ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-')
    # Spanish conjunctions are often omitted in human-authored Obsidian slugs.
    return ([regex]::Replace($normalized, '-y-', '-'))
}

# Index note basenames, frontmatter titles, aliases and H1 headings as valid targets.
$noteAliasIndex = @{}
foreach ($markdownFile in $allMarkdown) {
    $aliases = [System.Collections.Generic.List[string]]::new()
    $aliases.Add($markdownFile.BaseName)
    $noteContent = Get-Content -LiteralPath $markdownFile.FullName -Raw

    # Frontmatter title fields used by SEKB source records.
    if ($noteContent -match '(?m)^titulo:\s*(.+?)\s*$') {
        $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
    }
    # Obsidian aliases: support both inline arrays and YAML block lists.
    if ($noteContent -match '(?ms)^---\s*\r?\n(.*?)\r?\n---') {
        $frontmatter = $matches[1]
        if ($frontmatter -match '(?m)^aliases:\s*\[(.*?)\]\s*$') {
            foreach ($alias in [regex]::Matches($matches[1], '(["''])(.*?)\1|([^,]+)')) {
                $value = if ($alias.Groups[2].Success) { $alias.Groups[2].Value } else { $alias.Groups[3].Value }
                if (-not [string]::IsNullOrWhiteSpace($value)) { $aliases.Add($value.Trim()) }
            }
        }
        $insideAliases = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^aliases:\s*$') { $insideAliases = $true; continue }
            if ($insideAliases -and $line -match '^\s+-\s*(.+?)\s*$') {
                $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideAliases -and $line -notmatch '^\s') { $insideAliases = $false }
        }
    }
    if ($noteContent -match '(?m)^#\s+(.+?)\s*$') {
        $aliases.Add($matches[1].Trim())
    }

    foreach ($aliasValue in ($aliases | Select-Object -Unique)) {
        $key = Get-NormalizedNoteKey $aliasValue
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        if (-not $noteAliasIndex.ContainsKey($key)) {
            $noteAliasIndex[$key] = [System.Collections.Generic.List[System.IO.FileInfo]]::new()
        }
        $existingPaths = @($noteAliasIndex[$key] | ForEach-Object { $_.FullName })
        if ($markdownFile.FullName -notin $existingPaths) {
            $noteAliasIndex[$key].Add($markdownFile)
        }
    }
}
foreach ($relativePath in ($linkCheckPaths | Select-Object -Unique)) {
    $sourcePath = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Link-check source file is missing: $relativePath"
    }
    $text = Get-Content -LiteralPath $sourcePath -Raw
    if ($relativePath -eq $coveragePath) {
        $block3Start = $text.IndexOf('## 3. Diseño y construcción de software')
        $block4Start = $text.IndexOf('## 4. Arquitectura de software')
        $block5Start = $text.IndexOf('## 5. Datos y persistencia')
        if ($block3Start -lt 0 -or $block4Start -lt 0 -or $block5Start -lt 0) {
            throw 'Coverage map does not contain bounded Block 3 and Block 4 sections.'
        }
        $block3Text = $text.Substring($block3Start, $block4Start - $block3Start)
        $block4Text = $text.Substring($block4Start, $block5Start - $block4Start)
        $text = $block3Text + "`n" + $block4Text
    }
    # Ignore literal wikilink examples inside fenced and inline code.
    $fence = [char]96
    $fenceToken = [string]::new($fence, 3)
    $fencePattern = '(?ms)^\s*' + [regex]::Escape($fenceToken) + '[^\r\n]*\r?\n.*?^\s*' + [regex]::Escape($fenceToken) + '\s*$'
    $text = [regex]::Replace($text, $fencePattern, '')
    $inlineCodePattern = '(?<!`)' + [regex]::Escape([string]$fence) + '[^`\r\n]+' + [regex]::Escape([string]$fence) + '(?!`)'
    $text = [regex]::Replace($text, $inlineCodePattern, ' ')
    foreach ($match in [regex]::Matches($text, '\[\[([^\]]+)\]\]')) {
        $linkTarget = ($match.Groups[1].Value -split '\|')[0].Trim()
        # A link beginning with # is a valid heading reference in the current note.
        if ($linkTarget.StartsWith('#')) { continue }
        $target = ($linkTarget -split '#')[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -eq '...') {
            $linkErrors.Add("Empty or placeholder wikilink found in $relativePath : [[$linkTarget]]")
        }
        $candidate = $target -replace '/', [System.IO.Path]::DirectorySeparatorChar
        if ($candidate -notmatch '(?i)\.md$') { $candidate += '.md' }
        $candidatePath = Join-Path $root $candidate
        if (Test-Path -LiteralPath $candidatePath) { continue }
        $baseName = [System.IO.Path]::GetFileName($candidate)
        $matchesByName = @($allMarkdown | Where-Object { $_.Name -ieq $baseName })
        if ($matchesByName.Count -eq 0) {
            $normalizedTarget = Get-NormalizedNoteKey $target
            if ($noteAliasIndex.ContainsKey($normalizedTarget)) {
                $matchesByName = @($noteAliasIndex[$normalizedTarget] | Sort-Object FullName -Unique)
            }
        }
        if ($matchesByName.Count -eq 0) {
            $linkErrors.Add("Broken wikilink in $relativePath : [[$target]]")
        }
        if ($matchesByName.Count -gt 1) {
            $linkErrors.Add("Ambiguous wikilink in $relativePath : [[$target]]")
        }
    }
}

if ($linkErrors.Count -gt 0) {
    Write-Output "WIKILINK_ERRORS_BEGIN"
    foreach ($linkError in $linkErrors) {
        Write-Output ("WIKILINK_ERROR" + [char]9 + $linkError)
    }
    Write-Output "WIKILINK_ERRORS_END"
    throw "Wikilink validation found $($linkErrors.Count) issue(s). See WIKILINK_ERROR entries above."
}

# The 2011 product quality model is historical; the current source is 2023.
Assert-Contains '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md' 'nueve características'
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' 'figura como retirada'

Write-Output 'PASS: SEKB repository consistency checks'
) { $insideScopes = $true; continue }
            if ($insideScopes -and $line -match '^\s+-\s*(.+?)\s*$linkErrors = [System.Collections.Generic.List[string]]::new()

function Get-NormalizedNoteKey {
    param([string]$Name)
    # Remove only a Markdown suffix. Path.GetFileNameWithoutExtension would
    # truncate legitimate titles containing periods (for example "Rev. 2").
    $stem = ([string]$Name).Trim()
    if ($stem.EndsWith('.md', [System.StringComparison]::OrdinalIgnoreCase)) {
        $stem = $stem.Substring(0, $stem.Length - 3)
    }
    $stem = $stem.Normalize([Text.NormalizationForm]::FormD)
    $builder = [System.Text.StringBuilder]::new()
    foreach ($character in $stem.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    $normalized = ([regex]::Replace($builder.ToString().ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-')
    # Spanish conjunctions are often omitted in human-authored Obsidian slugs.
    return ([regex]::Replace($normalized, '-y-', '-'))
}

# Index note basenames, frontmatter titles, aliases and H1 headings as valid targets.
$noteAliasIndex = @{}
foreach ($markdownFile in $allMarkdown) {
    $aliases = [System.Collections.Generic.List[string]]::new()
    $aliases.Add($markdownFile.BaseName)
    $noteContent = Get-Content -LiteralPath $markdownFile.FullName -Raw

    # Frontmatter title fields used by SEKB source records.
    if ($noteContent -match '(?m)^titulo:\s*(.+?)\s*$') {
        $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
    }
    # Obsidian aliases: support both inline arrays and YAML block lists.
    if ($noteContent -match '(?ms)^---\s*\r?\n(.*?)\r?\n---') {
        $frontmatter = $matches[1]
        if ($frontmatter -match '(?m)^aliases:\s*\[(.*?)\]\s*$') {
            foreach ($alias in [regex]::Matches($matches[1], '(["''])(.*?)\1|([^,]+)')) {
                $value = if ($alias.Groups[2].Success) { $alias.Groups[2].Value } else { $alias.Groups[3].Value }
                if (-not [string]::IsNullOrWhiteSpace($value)) { $aliases.Add($value.Trim()) }
            }
        }
        $insideAliases = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^aliases:\s*$') { $insideAliases = $true; continue }
            if ($insideAliases -and $line -match '^\s+-\s*(.+?)\s*$') {
                $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideAliases -and $line -notmatch '^\s') { $insideAliases = $false }
        }
    }
    if ($noteContent -match '(?m)^#\s+(.+?)\s*$') {
        $aliases.Add($matches[1].Trim())
    }

    foreach ($aliasValue in ($aliases | Select-Object -Unique)) {
        $key = Get-NormalizedNoteKey $aliasValue
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        if (-not $noteAliasIndex.ContainsKey($key)) {
            $noteAliasIndex[$key] = [System.Collections.Generic.List[System.IO.FileInfo]]::new()
        }
        $existingPaths = @($noteAliasIndex[$key] | ForEach-Object { $_.FullName })
        if ($markdownFile.FullName -notin $existingPaths) {
            $noteAliasIndex[$key].Add($markdownFile)
        }
    }
}
foreach ($relativePath in ($linkCheckPaths | Select-Object -Unique)) {
    $sourcePath = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Link-check source file is missing: $relativePath"
    }
    $text = Get-Content -LiteralPath $sourcePath -Raw
    if ($relativePath -eq $coveragePath) {
        $block3Start = $text.IndexOf('## 3. Diseño y construcción de software')
        $block4Start = $text.IndexOf('## 4. Arquitectura de software')
        $block5Start = $text.IndexOf('## 5. Datos y persistencia')
        if ($block3Start -lt 0 -or $block4Start -lt 0 -or $block5Start -lt 0) {
            throw 'Coverage map does not contain bounded Block 3 and Block 4 sections.'
        }
        $block3Text = $text.Substring($block3Start, $block4Start - $block3Start)
        $block4Text = $text.Substring($block4Start, $block5Start - $block4Start)
        $text = $block3Text + "`n" + $block4Text
    }
    # Ignore literal wikilink examples inside fenced and inline code.
    $fence = [char]96
    $fenceToken = [string]::new($fence, 3)
    $fencePattern = '(?ms)^\s*' + [regex]::Escape($fenceToken) + '[^\r\n]*\r?\n.*?^\s*' + [regex]::Escape($fenceToken) + '\s*$'
    $text = [regex]::Replace($text, $fencePattern, '')
    $inlineCodePattern = '(?<!`)' + [regex]::Escape([string]$fence) + '[^`\r\n]+' + [regex]::Escape([string]$fence) + '(?!`)'
    $text = [regex]::Replace($text, $inlineCodePattern, ' ')
    foreach ($match in [regex]::Matches($text, '\[\[([^\]]+)\]\]')) {
        $linkTarget = ($match.Groups[1].Value -split '\|')[0].Trim()
        # A link beginning with # is a valid heading reference in the current note.
        if ($linkTarget.StartsWith('#')) { continue }
        $target = ($linkTarget -split '#')[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -eq '...') {
            $linkErrors.Add("Empty or placeholder wikilink found in $relativePath : [[$linkTarget]]")
        }
        $candidate = $target -replace '/', [System.IO.Path]::DirectorySeparatorChar
        if ($candidate -notmatch '(?i)\.md$') { $candidate += '.md' }
        $candidatePath = Join-Path $root $candidate
        if (Test-Path -LiteralPath $candidatePath) { continue }
        $baseName = [System.IO.Path]::GetFileName($candidate)
        $matchesByName = @($allMarkdown | Where-Object { $_.Name -ieq $baseName })
        if ($matchesByName.Count -eq 0) {
            $normalizedTarget = Get-NormalizedNoteKey $target
            if ($noteAliasIndex.ContainsKey($normalizedTarget)) {
                $matchesByName = @($noteAliasIndex[$normalizedTarget] | Sort-Object FullName -Unique)
            }
        }
        if ($matchesByName.Count -eq 0) {
            $linkErrors.Add("Broken wikilink in $relativePath : [[$target]]")
        }
        if ($matchesByName.Count -gt 1) {
            $linkErrors.Add("Ambiguous wikilink in $relativePath : [[$target]]")
        }
    }
}

if ($linkErrors.Count -gt 0) {
    Write-Output "WIKILINK_ERRORS_BEGIN"
    foreach ($linkError in $linkErrors) {
        Write-Output ("WIKILINK_ERROR" + [char]9 + $linkError)
    }
    Write-Output "WIKILINK_ERRORS_END"
    throw "Wikilink validation found $($linkErrors.Count) issue(s). See WIKILINK_ERROR entries above."
}

# The 2011 product quality model is historical; the current source is 2023.
Assert-Contains '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md' 'nueve características'
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' 'figura como retirada'

Write-Output 'PASS: SEKB repository consistency checks'
) {
                $scopeValues.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideScopes -and $line -notmatch '^\s') { $insideScopes = $false }
        }
    }
    foreach ($scope in $scopeValues) {
        if ($scope -notin $allowedScopes) {
            $metadataErrors.Add("Unknown ambito '$scope': $relative")
        }
    }
}
if ($encodingErrors.Count -gt 0) {
    $encodingErrors | ForEach-Object { Write-Output "ENCODING_ERROR\t$_" }
    throw "Encoding validation found $($encodingErrors.Count) issue(s)."
}
if ($metadataErrors.Count -gt 0) {
    $metadataErrors | ForEach-Object { Write-Output "METADATA_ERROR\t$_" }
    throw "Controlled vocabulary validation found $($metadataErrors.Count) issue(s)."
}

$linkErrors = [System.Collections.Generic.List[string]]::new()

function Get-NormalizedNoteKey {
    param([string]$Name)
    # Remove only a Markdown suffix. Path.GetFileNameWithoutExtension would
    # truncate legitimate titles containing periods (for example "Rev. 2").
    $stem = ([string]$Name).Trim()
    if ($stem.EndsWith('.md', [System.StringComparison]::OrdinalIgnoreCase)) {
        $stem = $stem.Substring(0, $stem.Length - 3)
    }
    $stem = $stem.Normalize([Text.NormalizationForm]::FormD)
    $builder = [System.Text.StringBuilder]::new()
    foreach ($character in $stem.ToCharArray()) {
        if ([Globalization.CharUnicodeInfo]::GetUnicodeCategory($character) -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($character)
        }
    }
    $normalized = ([regex]::Replace($builder.ToString().ToLowerInvariant(), '[^a-z0-9]+', '-')).Trim('-')
    # Spanish conjunctions are often omitted in human-authored Obsidian slugs.
    return ([regex]::Replace($normalized, '-y-', '-'))
}

# Index note basenames, frontmatter titles, aliases and H1 headings as valid targets.
$noteAliasIndex = @{}
foreach ($markdownFile in $allMarkdown) {
    $aliases = [System.Collections.Generic.List[string]]::new()
    $aliases.Add($markdownFile.BaseName)
    $noteContent = Get-Content -LiteralPath $markdownFile.FullName -Raw

    # Frontmatter title fields used by SEKB source records.
    if ($noteContent -match '(?m)^titulo:\s*(.+?)\s*$') {
        $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
    }
    # Obsidian aliases: support both inline arrays and YAML block lists.
    if ($noteContent -match '(?ms)^---\s*\r?\n(.*?)\r?\n---') {
        $frontmatter = $matches[1]
        if ($frontmatter -match '(?m)^aliases:\s*\[(.*?)\]\s*$') {
            foreach ($alias in [regex]::Matches($matches[1], '(["''])(.*?)\1|([^,]+)')) {
                $value = if ($alias.Groups[2].Success) { $alias.Groups[2].Value } else { $alias.Groups[3].Value }
                if (-not [string]::IsNullOrWhiteSpace($value)) { $aliases.Add($value.Trim()) }
            }
        }
        $insideAliases = $false
        foreach ($line in ($frontmatter -split '\r?\n')) {
            if ($line -match '^aliases:\s*$') { $insideAliases = $true; continue }
            if ($insideAliases -and $line -match '^\s+-\s*(.+?)\s*$') {
                $aliases.Add($matches[1].Trim().Trim([char]34).Trim([char]39))
                continue
            }
            if ($insideAliases -and $line -notmatch '^\s') { $insideAliases = $false }
        }
    }
    if ($noteContent -match '(?m)^#\s+(.+?)\s*$') {
        $aliases.Add($matches[1].Trim())
    }

    foreach ($aliasValue in ($aliases | Select-Object -Unique)) {
        $key = Get-NormalizedNoteKey $aliasValue
        if ([string]::IsNullOrWhiteSpace($key)) { continue }
        if (-not $noteAliasIndex.ContainsKey($key)) {
            $noteAliasIndex[$key] = [System.Collections.Generic.List[System.IO.FileInfo]]::new()
        }
        $existingPaths = @($noteAliasIndex[$key] | ForEach-Object { $_.FullName })
        if ($markdownFile.FullName -notin $existingPaths) {
            $noteAliasIndex[$key].Add($markdownFile)
        }
    }
}
foreach ($relativePath in ($linkCheckPaths | Select-Object -Unique)) {
    $sourcePath = Join-Path $root $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Link-check source file is missing: $relativePath"
    }
    $text = Get-Content -LiteralPath $sourcePath -Raw
    if ($relativePath -eq $coveragePath) {
        $block3Start = $text.IndexOf('## 3. Diseño y construcción de software')
        $block4Start = $text.IndexOf('## 4. Arquitectura de software')
        $block5Start = $text.IndexOf('## 5. Datos y persistencia')
        if ($block3Start -lt 0 -or $block4Start -lt 0 -or $block5Start -lt 0) {
            throw 'Coverage map does not contain bounded Block 3 and Block 4 sections.'
        }
        $block3Text = $text.Substring($block3Start, $block4Start - $block3Start)
        $block4Text = $text.Substring($block4Start, $block5Start - $block4Start)
        $text = $block3Text + "`n" + $block4Text
    }
    # Ignore literal wikilink examples inside fenced and inline code.
    $fence = [char]96
    $fenceToken = [string]::new($fence, 3)
    $fencePattern = '(?ms)^\s*' + [regex]::Escape($fenceToken) + '[^\r\n]*\r?\n.*?^\s*' + [regex]::Escape($fenceToken) + '\s*$'
    $text = [regex]::Replace($text, $fencePattern, '')
    $inlineCodePattern = '(?<!`)' + [regex]::Escape([string]$fence) + '[^`\r\n]+' + [regex]::Escape([string]$fence) + '(?!`)'
    $text = [regex]::Replace($text, $inlineCodePattern, ' ')
    foreach ($match in [regex]::Matches($text, '\[\[([^\]]+)\]\]')) {
        $linkTarget = ($match.Groups[1].Value -split '\|')[0].Trim()
        # A link beginning with # is a valid heading reference in the current note.
        if ($linkTarget.StartsWith('#')) { continue }
        $target = ($linkTarget -split '#')[0].Trim()
        if ([string]::IsNullOrWhiteSpace($target) -or $target -eq '...') {
            $linkErrors.Add("Empty or placeholder wikilink found in $relativePath : [[$linkTarget]]")
        }
        $candidate = $target -replace '/', [System.IO.Path]::DirectorySeparatorChar
        if ($candidate -notmatch '(?i)\.md$') { $candidate += '.md' }
        $candidatePath = Join-Path $root $candidate
        if (Test-Path -LiteralPath $candidatePath) { continue }
        $baseName = [System.IO.Path]::GetFileName($candidate)
        $matchesByName = @($allMarkdown | Where-Object { $_.Name -ieq $baseName })
        if ($matchesByName.Count -eq 0) {
            $normalizedTarget = Get-NormalizedNoteKey $target
            if ($noteAliasIndex.ContainsKey($normalizedTarget)) {
                $matchesByName = @($noteAliasIndex[$normalizedTarget] | Sort-Object FullName -Unique)
            }
        }
        if ($matchesByName.Count -eq 0) {
            $linkErrors.Add("Broken wikilink in $relativePath : [[$target]]")
        }
        if ($matchesByName.Count -gt 1) {
            $linkErrors.Add("Ambiguous wikilink in $relativePath : [[$target]]")
        }
    }
}

if ($linkErrors.Count -gt 0) {
    Write-Output "WIKILINK_ERRORS_BEGIN"
    foreach ($linkError in $linkErrors) {
        Write-Output ("WIKILINK_ERROR" + [char]9 + $linkError)
    }
    Write-Output "WIKILINK_ERRORS_END"
    throw "Wikilink validation found $($linkErrors.Count) issue(s). See WIKILINK_ERROR entries above."
}

# The 2011 product quality model is historical; the current source is 2023.
Assert-Contains '03-fuentes/ISO-IEC 25010-2023 - Modelo de calidad del producto.md' 'nueve características'
Assert-Contains '03-fuentes/ISO-IEC 25010 - Calidad de sistemas y software.md' 'figura como retirada'

Write-Output 'PASS: SEKB repository consistency checks'
