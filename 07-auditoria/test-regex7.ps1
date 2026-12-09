$t = Get-Content -Raw '04-plantillas\concept.md'
Write-Host ("Length: {0}" -f $t.Length)
Write-Host ("First 500 chars:")
Write-Host $t.Substring(0, [Math]::Min(500, $t.Length))