$t = Get-Content -Raw '01-mapas\MOC - Fundamentos.md'

function Get-Value {
    param([string]$Content, [string]$Key)
    if($Content -match "{0}:\s*([\w-]+)" -f [regex]::Escape($Key)){
        return $matches[1]
    }
    return $null
}

$ambitosVal = Get-Value $t 'ambitos'
Write-Host "ambitosVal: '$ambitosVal'"
if($ambitosVal -and $ambitosVal -ne '[]' -and $ambitosVal -ne '[ ]'){
    Write-Host "HAS AMBITOS: true"
} else {
    Write-Host "HAS AMBITOS: false"
}