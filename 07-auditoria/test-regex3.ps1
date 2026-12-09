$content = "estado: draft\r\n---\r\n# {{title}}"

# Test current pattern
$pattern1 = 'estado:\s*(\[.*?\]|\S+)'
if($content -match $pattern1) {
    Write-Host "Pattern 1 MATCH: '$($matches[1])'"
} else {
    Write-Host "Pattern 1 NO MATCH"
}

# Test with proper line ending handling
$pattern2 = 'estado:\s*(\[.*?\]|[^\r\n]+)'
if($content -match $pattern2) {
    Write-Host "Pattern 2 MATCH: '$($matches[1])'"
} else {
    Write-Host "Pattern 2 NO MATCH"
}

# Test with explicit line ending
$pattern3 = 'estado:\s*([^\r\n]+)'
if($content -match $pattern3) {
    Write-Host "Pattern 3 MATCH: '$($matches[1])'"
} else {
    Write-Host "Pattern 3 NO MATCH"
}