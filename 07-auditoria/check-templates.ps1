$files = Get-ChildItem '04-plantillas' -Filter *.md
foreach($f in $files){
    $t = Get-Content -Raw $f.FullName
    if($t -like '*tipo:*') { 
        Write-Host ("{0}: HAS TIPO" -f $f.Name) 
    } else { 
        Write-Host ("{0}: NO TIPO (corrupted)" -f $f.Name) 
    }
}