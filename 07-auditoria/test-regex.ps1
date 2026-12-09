$t = Get-Content -Raw '01-mapas\MOC - Fundamentos.md'
if ($t -match '(?m)^ambitos:\s*(\[.*?\])') {
    Write-Host "MATCH: $($matches[1])"
} else {
    Write-Host "NO MATCH"
}