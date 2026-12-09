$t = Get-Content -Raw '04-plantillas\concept.md'

# Find 'estado' in the content
$idx = $t.IndexOf('estado:')
if($idx -ge 0) {
    $context = $t.Substring($idx, 50)
    Write-Host ("Context: '{0}'" -f $context)
    Write-Host ("Bytes: {0}" -f ([System.Text.Encoding]::UTF8.GetBytes($context) -join ' '))
} else {
    Write-Host "'estado:' not found"
}

# Test simple pattern
if($t -match 'estado:') {
    Write-Host "Found 'estado:'"
} else {
    Write-Host "'estado:' not found"
}