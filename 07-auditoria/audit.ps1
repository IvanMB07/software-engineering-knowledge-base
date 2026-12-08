param([string]$VaultPath=(Get-Location).Path)
$types=@('concept','principle','pattern','practice','methodology','architecture','technology','tool','standard','procedure','configuration','case-study','decision','map','source')
$files=Get-ChildItem $VaultPath -Recurse -Filter *.md
Write-Output "Notas: $($files.Count)"
foreach($file in $files){$t=Get-Content -Raw $file.FullName;if($t -notmatch '(?m)^tipo:\s*([\w-]+)'){Write-Warning "Sin tipo: $($file.FullName)"}elseif($types -notcontains $Matches[1]){Write-Warning "Tipo inválido: $($file.FullName)"}}
