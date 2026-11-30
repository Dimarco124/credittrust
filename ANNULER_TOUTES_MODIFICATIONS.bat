@echo off
chcp 65001 >nul
title Annulation des Modifications - CrediTrust
color 0C

echo.
echo ═══════════════════════════════════════════════════════════════
echo   ⚠️  ANNULATION DE TOUTES LES MODIFICATIONS
echo ═══════════════════════════════════════════════════════════════
echo.
echo Ce script va ANNULER toutes les modifications effectuées sur :
echo.
echo   1. frontend-web/src/styles.css
echo   2. frontend-web/index.html
echo   3. frontend-web/src/components/ScoreGauge.jsx
echo   4. frontend-web/src/components/MobileSimulatorView.jsx
echo   5. frontend-web/src/App.jsx
echo.
echo ⚠️  ATTENTION: Cette action est IRRÉVERSIBLE!
echo.
echo Les fichiers seront restaurés depuis Git ou depuis GitHub.
echo.
set /p confirm="Êtes-vous SÛR de vouloir annuler? (OUI/non): "

if /i not "%confirm%"=="OUI" (
    echo.
    echo ❌ Annulation de l'opération. Aucun fichier n'a été modifié.
    pause
    exit /b 0
)

echo.
echo [1/5] Vérification de Git...
cd "c:\wamp64\www\APP_IGL3\scoring-main"

git status >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Repository Git trouvé
    echo.
    echo [2/5] Restauration des fichiers depuis Git...
    
    git restore frontend-web/src/styles.css
    git restore frontend-web/index.html
    git restore frontend-web/src/components/ScoreGauge.jsx
    git restore frontend-web/src/components/MobileSimulatorView.jsx
    git restore frontend-web/src/App.jsx
    
    if %errorlevel% equ 0 (
        echo ✅ Tous les fichiers ont été restaurés depuis Git!
        echo.
        echo [3/5] Nettoyage des fichiers de documentation...
        del /q "MODIFICATIONS_EFFECTUEES.md" 2>nul
        del /q "INSTRUCTIONS_RESTAURATION.md" 2>nul
        del /q "SOLUTION_RESTAURATION_URGENTE.md" 2>nul
        del /q "GUIDE_VISUEL_RESTAURATION.md" 2>nul
        del /q "RESTAURER_APP_JSX.bat" 2>nul
        
        echo.
        echo [4/5] Suppression des backups...
        rmdir /s /q "frontend-web\src\.backup" 2>nul
        
        echo.
        echo [5/5] Finalisation...
        echo.
        echo ══════════════════════════════════════════════════════════
        echo   ✅ RESTAURATION COMPLÈTE TERMINÉE!
        echo ══════════════════════════════════════════════════════════
        echo.
        echo Toutes les modifications ont été annulées.
        echo Vos fichiers sont revenus à leur état d'origine.
        echo.
        echo Vous pouvez maintenant relancer l'application :
        echo   cd frontend-web
        echo   npm run dev
        echo.
        pause
        exit /b 0
    ) else (
        echo ❌ Erreur lors de la restauration Git.
        goto :manual_instructions
    )
) else (
    echo ⚠️  Git n'est pas initialisé sur ce projet.
    goto :manual_instructions
)

:manual_instructions
echo.
echo ══════════════════════════════════════════════════════════════
echo   INSTRUCTIONS MANUELLES DE RESTAURATION
echo ══════════════════════════════════════════════════════════════
echo.
echo Pour annuler manuellement les modifications, vous avez 2 options :
echo.
echo OPTION 1 : Utiliser Shadow Copy Windows
echo ─────────────────────────────────────────
echo 1. Ouvrez l'Explorateur Windows
echo 2. Naviguez vers chaque fichier modifié :
echo    - c:\wamp64\www\APP_IGL3\scoring-main\frontend-web\src\styles.css
echo    - c:\wamp64\www\APP_IGL3\scoring-main\frontend-web\index.html
echo    - c:\wamp64\www\APP_IGL3\scoring-main\frontend-web\src\components\ScoreGauge.jsx
echo    - c:\wamp64\www\APP_IGL3\scoring-main\frontend-web\src\components\MobileSimulatorView.jsx
echo    - c:\wamp64\www\APP_IGL3\scoring-main\frontend-web\src\App.jsx
echo.
echo 3. Pour CHAQUE fichier :
echo    - Clic droit → "Restaurer les versions précédentes"
echo    - Sélectionnez une version AVANT le 23/11/2026
echo    - Cliquez sur "Restaurer..."
echo.
echo OPTION 2 : Télécharger depuis GitHub
echo ─────────────────────────────────────
echo 1. Allez sur : https://github.com/Dimarco124/scoring
echo 2. Téléchargez chaque fichier depuis le repository
echo 3. Remplacez les fichiers locaux
echo.
echo OPTION 3 : Cloner à nouveau le projet
echo ─────────────────────────────────────
echo 1. Renommez le dossier actuel :
echo    ren "c:\wamp64\www\APP_IGL3\scoring-main" "scoring-main-backup"
echo.
echo 2. Clonez le projet à nouveau :
echo    cd c:\wamp64\www\APP_IGL3
echo    git clone https://github.com/Dimarco124/scoring.git scoring-main
echo.
echo 3. Restaurez votre base de données et configuration
echo.
pause
exit /b 1
