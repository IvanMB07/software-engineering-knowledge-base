$content = "estado: draft`r`n---`r`n# {{title}}"

Write-Host "Content bytes:"
[System.Text.Encoding]::UTF8.GetBytes($content) | ForEach-Object { Write-Host "$_ " -NoNewline }
Write-Host ""

# Test with explicit character class excluding CR and LF
$pattern = 'estado:\s*([^\r\n]+)'
if($content -match $pattern) {
    Write-Host "Pattern MATCH: '$($matches[1])'"
} else {
    Write-Host "Pattern NO MATCH"
}