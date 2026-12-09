$t = Get-Content -Raw '04-plantillas\concept.md'

function Get-Value {
    param([string]$Content, [string]$Key)
    if($Content -match "{0}:\s*(\[.*?\]|[^\r\n]+)" -f [regex]::Escape($Key)){
        return $matches[1]
    }
    return $null
}

$estadoVal = Get-Value $t 'estado'
Write-Host "estadoVal: '$estadoVal'"
if($estadoVal -and $estadoVal -notin @('inbox','draft','validated','deprecated')){
    Write-Host "INVALID ESTADO"
} else {
    Write-Host "VALID ESTADO"
}