$t = Get-Content -Raw '01-mapas\MOC - Fundamentos.md'

# Test different patterns
$patterns = @(
    'ambitos:\s*(\[.*?\])',
    'ambitos:\s*([\w-]+)',
    'ambitos:\s*(\S+)',
    'ambitos:\s*(.+)'
)

foreach($pattern in $patterns) {
    if($t -match $pattern) {
        Write-Host "PATTERN: $pattern"
        Write-Host "  MATCH: $($matches[0])"
        Write-Host "  GROUP1: $($matches[1])"
    } else {
        Write-Host "PATTERN: $pattern - NO MATCH"
    }
}