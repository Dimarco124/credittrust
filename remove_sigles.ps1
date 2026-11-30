# Script pour retirer tous les sigles BF/BNF et emojis
$files = Get-ChildItem -Path ".\backend-laravel\",".\frontend-web\",".\mobile-app\" -Include *.php,*.jsx,*.js -Recurse

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    
    # Retirer les sigles entre parenthèses
    $content = $content -replace '\s*\(BF\d+[^\)]*\)', ''
    $content = $content -replace '\s*\(BNF\d+[^\)]*\)', ''
    
    # Retirer les emojis courants
    $content = $content -replace '🔒', ''
    $content = $content -replace '📊', ''
    $content = $content -replace '🚀', ''
    $content = $content -replace '⚡', ''
    $content = $content -replace '✅', ''
    $content = $content -replace '🎯', ''
    $content = $content -replace '📈', ''
    $content = $content -replace '💡', ''
    $content = $content -replace '🔍', ''
    $content = $content -replace '📱', ''
    $content = $content -replace '💻', ''
    $content = $content -replace '🧮', ''
    
    # Sauvegarder
    $content | Set-Content $file.FullName -Encoding UTF8 -NoNewline
    Write-Host "Traité: $($file.Name)"
}

Write-Host "`nTerminé! Tous les sigles BF/BNF et emojis ont été retirés."
