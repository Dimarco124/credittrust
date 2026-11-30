@echo off
chcp 65001 >nul
title Remplacement Total: FinScore → CrediTrust
color 0E

echo.
echo ═══════════════════════════════════════════════════════════════
echo   REMPLACEMENT TOTAL: FinScore → CrediTrust
echo ═══════════════════════════════════════════════════════════════
echo.
echo Ce script va remplacer TOUTES les occurrences de "FinScore"
echo par "CrediTrust" dans TOUS les fichiers du projet.
echo.
echo ⚠️  IMPORTANT: Ferme VS Code ou ton éditeur avant de continuer!
echo.
pause
echo.

echo Remplacement en cours...
echo.

REM Remplacer dans tous les fichiers .md
powershell -Command "Get-ChildItem -Path . -Filter *.md -Recurse -File | ForEach-Object { $content = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8); $newContent = $content -replace 'FinScore Pro', 'CrediTrust' -replace 'FinScore', 'CrediTrust'; if ($content -ne $newContent) { [System.IO.File]::WriteAllText($_.FullName, $newContent, [System.Text.Encoding]::UTF8); Write-Host \"✓ $($_.Name)\" -ForegroundColor Green } }"

echo.
echo ✓ Fichiers .md traités
echo.

REM Remplacer dans tous les fichiers .bat
powershell -Command "Get-ChildItem -Path . -Filter *.bat -Recurse -File | ForEach-Object { if ($_.Name -ne 'REMPLACER_TOUT_CREDITRUST.bat') { $content = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8); $newContent = $content -replace 'FinScore Pro', 'CrediTrust' -replace 'FinScore', 'CrediTrust'; if ($content -ne $newContent) { [System.IO.File]::WriteAllText($_.FullName, $newContent, [System.Text.Encoding]::UTF8); Write-Host \"✓ $($_.Name)\" -ForegroundColor Green } } }"

echo ✓ Fichiers .bat traités
echo.

REM Remplacer dans tous les fichiers .ps1
powershell -Command "Get-ChildItem -Path . -Filter *.ps1 -Recurse -File | ForEach-Object { $content = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8); $newContent = $content -replace 'FinScore Pro', 'CrediTrust' -replace 'FinScore', 'CrediTrust'; if ($content -ne $newContent) { [System.IO.File]::WriteAllText($_.FullName, $newContent, [System.Text.Encoding]::UTF8); Write-Host \"✓ $($_.Name)\" -ForegroundColor Green } }"

echo ✓ Fichiers .ps1 traités
echo.

REM Remplacer dans tous les fichiers .txt
powershell -Command "Get-ChildItem -Path . -Filter *.txt -Recurse -File | ForEach-Object { $content = [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8); $newContent = $content -replace 'FinScore Pro', 'CrediTrust' -replace 'FinScore', 'CrediTrust'; if ($content -ne $newContent) { [System.IO.File]::WriteAllText($_.FullName, $newContent, [System.Text.Encoding]::UTF8); Write-Host \"✓ $($_.Name)\" -ForegroundColor Green } }"

echo ✓ Fichiers .txt traités
echo.

echo.
echo ═══════════════════════════════════════════════════════════════
echo   ✓ REMPLACEMENT TERMINÉ!
echo ═══════════════════════════════════════════════════════════════
echo.
echo Vérification: Recherche des occurrences restantes...
echo.

findstr /s /i /n "FinScore" *.md *.bat *.ps1 *.txt 2>nul

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ⚠️  Certains fichiers contiennent encore "FinScore"
    echo    Ceci peut être normal dans les fichiers de backup ou logs
    echo.
) else (
    echo.
    echo ✅ Aucune occurrence de "FinScore" trouvée!
    echo    Le remplacement est complet!
    echo.
)

echo.
echo ═══════════════════════════════════════════════════════════════
echo   Ton application s'appelle maintenant: CrediTrust! 🎉
echo ═══════════════════════════════════════════════════════════════
echo.
pause
