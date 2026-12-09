$files = @(
    "test-getvalue.ps1",
    "test-getvalue2.ps1",
    "test-getvalue3.ps1",
    "test-regex.ps1",
    "test-regex2.ps1",
    "test-regex3.ps1",
    "test-regex4.ps1",
    "test-regex5.ps1",
    "test-regex6.ps1",
    "test-regex7.ps1",
    "test-template.ps1",
    "check-templates.ps1",
    "debug-audit.ps1",
    "debug-estado.ps1",
    "debug-regex.ps1",
    "debug-regex2.ps1",
    "debug2.ps1",
    "debug.ps1",
    "cleanup.ps1",
    "cleanup-final.ps1",
    "fix-all.ps1",
    "fix-final-literal-newlines.ps1",
    "fix-newlines.ps1",
    "fix-newlines-v2.ps1",
    "fix-newlines-v3.ps1",
    "fix-templates.ps1",
    "find-placeholders.ps1",
    "final-cleanup.ps1",
    "fix-templates.ps1"
)

foreach($f in $files) {
    $path = "07-auditoria\$f"
    if(Test-Path $path) {
        Remove-Item $path -Force
        Write-Host "Removed: $f"
    }
}