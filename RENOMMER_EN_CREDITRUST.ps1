# Script de remplacement CrediTrust → CrediTrust
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  RENOMMAGE: CrediTrust → CrediTrust" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

$files = @(
    "SPEECH_PRESENTATION_JURY.md",
    "EXPLICATION_DETAILLEE_MODELE_ML.md",
    "GUIDE_PRESENTATION_VISUEL.md",
    "FAQ_QUESTIONS_JURY.md",
    "AIDE_MEMOIRE_PRESENTATION.md",
    "INDEX_DOCUMENTATION_PRESENTATION.md",
    "LANCER_APP_MOBILE_SIMPLE.bat",
    "README.md",
    "README_FINAL.md",
    "RESUME_CORRECTIONS.md",
    "VALIDATION_FINALE.md",
    "VISUALISATION_SITUATION.md",
    "ACCELERATION_SCORING.md",
    "RESTAURER_APP_JSX.bat",
    "RESTAURER_SHADOW_COPY.ps1",
    "RAPPORT_INTERVENTION.md"
)

$count = 0

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "→ Traitement de $file..." -ForegroundColor Gray
        
        try {
            $content = Get-Content $file -Raw -Encoding UTF8
            $newContent = $content -replace 'CrediTrust', 'CrediTrust' -replace 'CrediTrust', 'CrediTrust'
            
            if ($content -ne $newContent) {
                Set-Content $file -Value $newContent -Encoding UTF8 -NoNewline
                $count++
                Write-Host "  ✓ Modifié" -ForegroundColor Green
            } else {
                Write-Host "  - Aucun changement" -ForegroundColor DarkGray
            }
        } catch {
            Write-Host "  ✗ Erreur: $_" -ForegroundColor Red
        }
    } else {
        Write-Host "  ⚠ Fichier introuvable" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  ✓ Terminé: $count fichiers modifiés" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "L'application s'appelle maintenant: CrediTrust" -ForegroundColor Yellow
Write-Host ""
