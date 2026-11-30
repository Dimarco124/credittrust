@echo off
chcp 65001 >nul
color 0A
title Restauration de App.jsx - CrediTrust

echo.
echo ═══════════════════════════════════════════════════════════════
echo   RESTAURATION AUTOMATIQUE DE App.jsx
echo   Plateforme CrediTrust - Microfinance
echo ═══════════════════════════════════════════════════════════════
echo.
echo [INFO] Ce script va tenter de restaurer App.jsx depuis Git
echo.

cd /d "%~dp0"

echo [1/4] Vérification de l'environnement...
if not exist "frontend-web\src\App.jsx" (
    echo [ERREUR] Le fichier App.jsx n'existe pas !
    pause
    exit /b 1
)

echo [2/4] Création d'une sauvegarde du fichier corrompu...
if not exist "frontend-web\src\.backup\" mkdir "frontend-web\src\.backup\"
copy "frontend-web\src\App.jsx" "frontend-web\src\.backup\App_avant_restauration_%date:~-4,4%%date:~-7,2%%date:~-10,2%_%time:~0,2%%time:~3,2%%time:~6,2%.jsx" >nul
if %errorlevel% equ 0 (
    echo [OK] Sauvegarde créée
) else (
    echo [ATTENTION] Impossible de créer la sauvegarde
)

echo [3/4] Vérification de Git...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERREUR] Git n'est pas installé ou pas dans le PATH
    echo.
    echo SOLUTION ALTERNATIVE :
    echo 1. Faites un clic droit sur frontend-web\src\App.jsx
    echo 2. Sélectionnez "Restaurer les versions précédentes"
    echo 3. Choisissez une version avant le 23/11/2026
    echo 4. Cliquez sur "Restaurer"
    echo.
    pause
    exit /b 1
)

echo [4/4] Restauration depuis Git...
git restore frontend-web/src/App.jsx 2>nul
if %errorlevel% equ 0 (
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo   ✓ RESTAURATION RÉUSSIE !
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo [SUCCÈS] Le fichier App.jsx a été restauré depuis Git
    echo.
    echo PROCHAINES ÉTAPES :
    echo 1. Ouvrez App.jsx dans Visual Studio Code
    echo 2. Consultez SOLUTION_RESTAURATION_URGENTE.md
    echo 3. Appliquez les modifications manuellement
    echo.
) else (
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo   ⚠ Git Restore Impossible
    echo ═══════════════════════════════════════════════════════════════
    echo.
    echo [INFO] Ce n'est pas un dépôt Git ou le fichier n'est pas versionné
    echo.
    echo UTILISEZ LA MÉTHODE MANUELLE :
    echo.
    echo Option 1 : Shadow Copy Windows (RECOMMANDÉ)
    echo ─────────────────────────────────────────────
    echo 1. Faites un clic droit sur frontend-web\src\App.jsx
    echo 2. Sélectionnez "Restaurer les versions précédentes"
    echo 3. Choisissez une version AVANT aujourd'hui
    echo 4. Cliquez sur "Restaurer"
    echo.
    echo Option 2 : Télécharger depuis GitHub
    echo ─────────────────────────────────────────────
    echo 1. Allez sur https://github.com/Dimarco124/scoring
    echo 2. Naviguez vers frontend-web/src/App.jsx
    echo 3. Cliquez sur "Raw" et copiez le contenu
    echo 4. Collez dans votre fichier local
    echo.
)

echo.
echo Appuyez sur une touche pour fermer...
pause >nul
