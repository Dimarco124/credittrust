# Script de nettoyage complet - Version commercialisable
Write-Host "Nettoyage de l'application pour commercialisation..." -ForegroundColor Green

# Fichiers à traiter (exclure node_modules)
$files = Get-ChildItem -Path ".\frontend-web\src",".\mobile-app\src",".\backend-laravel" -Include *.jsx,*.js,*.php -Recurse | 
    Where-Object { $_.FullName -notmatch "node_modules" }

$count = 0
foreach ($file in $files) {
    $modified = $false
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    
    # Retirer TOUS les emojis (plage Unicode complète)
    $newContent = $content -replace '[\u{1F300}-\u{1F9FF}]', ''
    $newContent = $newContent -replace '[\u{2600}-\u{26FF}]', ''
    $newContent = $newContent -replace '[\u{2700}-\u{27BF}]', ''
    $newContent = $newContent -replace '[✅✓✔❌❎⚠⚡💡🔒🚀📊📱💻🧮🎯📈🔍]', ''
    
    # Retirer UIYA et références universitaires
    $newContent = $newContent -replace 'UIYA\s*&bull;\s*Microfinance', 'CrediTrust'
    $newContent = $newContent -replace 'UIYA\s*\(Yamoussoukro,\s*Côte\s*d''Ivoire\)', 'Institution de Microfinance'
    $newContent = $newContent -replace 'UIYA', 'CrediTrust'
    $newContent = $newContent -replace '@uiya\.ci', '@example.com'
    $newContent = $newContent -replace 'Établissement académique\s*:', 'Institution :'
    $newContent = $newContent -replace 'Plateforme certifiée UIYA pour', 'Plateforme professionnelle pour'
    $newContent = $newContent -replace 'universitaire|Université', 'professionnel'
    $newContent = $newContent -replace 'jury universitaire', 'comité d''experts'
    $newContent = $newContent -replace 'prototype universitaire', 'système professionnel'
    
    if ($content -ne $newContent) {
        $newContent | Set-Content $file.FullName -Encoding UTF8 -NoNewline
        $modified = $true
        $count++
        Write-Host "  ✓ $($file.Name)" -ForegroundColor Cyan
    }
}

Write-Host "`nTerminé! $count fichiers nettoyés." -ForegroundColor Green
Write-Host "Application prête pour commercialisation." -ForegroundColor Yellow
