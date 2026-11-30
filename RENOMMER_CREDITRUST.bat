@echo off
chcp 65001 >nul
title Renommage CrediTrust → CrediTrust
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo   RENOMMAGE: CrediTrust → CrediTrust
echo ═══════════════════════════════════════════════════════════════
echo.
echo Ce script va remplacer toutes les occurrences de "CrediTrust"
echo par "CrediTrust" dans les documents de présentation.
echo.
echo Ferme d'abord tous les fichiers ouverts dans ton éditeur!
echo.
pause
echo.

powershell -Command "$files = @('SPEECH_PRESENTATION_JURY.md','EXPLICATION_DETAILLEE_MODELE_ML.md','GUIDE_PRESENTATION_VISUEL.md','FAQ_QUESTIONS_JURY.md','AIDE_MEMOIRE_PRESENTATION.md','INDEX_DOCUMENTATION_PRESENTATION.md','LANCER_APP_MOBILE_SIMPLE.bat','README.md','README_FINAL.md','RESUME_CORRECTIONS.md','VALIDATION_FINALE.md','VISUALISATION_SITUATION.md','ACCELERATION_SCORING.md','RESTAURER_APP_JSX.bat','RESTAURER_SHADOW_COPY.ps1','RAPPORT_INTERVENTION.md'); $count = 0; foreach ($f in $files) { if (Test-Path $f) { Write-Host \"→ $f\" -ForegroundColor Gray; $c = [System.IO.File]::ReadAllText($f, [System.Text.Encoding]::UTF8); $n = $c -replace 'CrediTrust', 'CrediTrust' -replace 'CrediTrust', 'CrediTrust'; if ($c -ne $n) { [System.IO.File]::WriteAllText($f, $n, [System.Text.Encoding]::UTF8); $count++; Write-Host \"  ✓ Modifié\" -ForegroundColor Green } else { Write-Host \"  - Aucun changement\" -ForegroundColor DarkGray } } }; Write-Host \"\"; Write-Host \"✓ Terminé: $count fichiers modifiés\" -ForegroundColor Green"

echo.
echo ═══════════════════════════════════════════════════════════════
echo   ✓ Renommage terminé!
echo ═══════════════════════════════════════════════════════════════
echo.
echo L'application s'appelle maintenant: CrediTrust
echo.
pause
