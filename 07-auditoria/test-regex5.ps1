$t = Get-Content -Raw '04-plantillas\concept.md'

# Check the actual bytes around 'estado:'
$bytes = [System.Text.Encoding]::UTF8.GetBytes($t)
for($i=0; $i -lt $bytes.Length; $i++) {
    if($bytes[$i] -eq 101 -and $i+5 -lt $bytes.Length) { # 'e'
        $substr = [System.Text.Encoding]::UTF8.GetString($bytes, $i, 20)
        if($substr -like 'estado:*') {
            Write-Host ("Found at index {0}: '{1}'" -f $i, $substr)
            Write-Host ("Bytes: {0}" -f ($bytes[$i..($i+19)] -join ' '))
            break
        }
    }
}

# Test regex with explicit CR LF handling
$pattern = 'estado:\s*([^\r\n]+)'
if($t -match $pattern) {
    Write-Host ("MATCH: '{0}'" -f $matches[1])
} else {
    Write-Host "NO MATCH"
}