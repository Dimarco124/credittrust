@echo off
title Diagnostic du Scoring
color 0E

echo ============================================================
echo   DIAGNOSTIC DU SYSTEME DE SCORING
echo ============================================================
echo.

echo [1] Verification de Python...
python --version
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Python n'est pas installe ou pas dans le PATH
    goto :end
)
echo OK - Python installe
echo.

echo [2] Verification des packages Python...
python -c "import pandas, numpy, sklearn, joblib; print('OK - Tous les packages installes')" 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Packages Python manquants
    echo Installation automatique...
    pip install pandas numpy scikit-learn joblib
)
echo.

echo [3] Verification du modele .joblib...
if exist "model_scoring_microfinance_v1.joblib" (
    echo OK - Modele trouve
) else (
    echo ERREUR: Fichier model_scoring_microfinance_v1.joblib introuvable
    echo Verifiez qu'il est bien a la racine du projet
    goto :end
)
echo.

echo [4] Test du script de prediction...
cd backend-laravel\storage\app
echo {"age": 34, "sexe": "M", "ville": "Abidjan", "activite": "commerce", "revenu_mensuel_estime_fcfa": 150000, "anciennete_mobile_money_mois": 24, "volume_mm_mensuel_fcfa": 200000, "factures_cie_sodeci_payees_pct": 0.9, "nb_credits_anterieurs": 2, "montant_demande_fcfa": 500000, "duree_mois": 12} | python predict_bridge.py ..\..\..\model_scoring_microfinance_v1.joblib
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Le script de prediction ne fonctionne pas
    goto :end
)
cd ..\..\..
echo OK - Script de prediction fonctionnel
echo.

echo [5] Verification du serveur Python HTTP...
curl -s http://localhost:5000/health >nul 2>&1
if %ERRORLEVEL% EQ 0 (
    echo OK - Serveur Python HTTP demarre sur http://localhost:5000
    curl http://localhost:5000/health
) else (
    echo ATTENTION: Serveur Python HTTP non demarre
    echo Pour des performances optimales, lancez: DEMARRER_SERVEUR_PYTHON.bat
)
echo.

echo [6] Verification de la configuration Laravel...
cd backend-laravel
if exist ".env" (
    echo OK - Fichier .env existe
    findstr /C:"PYTHON_ML_HTTP_URL" .env >nul
    if %ERRORLEVEL% EQ 0 (
        echo OK - PYTHON_ML_HTTP_URL configure
    ) else (
        echo INFO: PYTHON_ML_HTTP_URL non configure (mode direct utilise)
    )
) else (
    echo ERREUR: Fichier .env introuvable
    goto :end
)
cd ..
echo.

echo ============================================================
echo   DIAGNOSTIC TERMINE
echo ============================================================
echo.
echo Si tous les tests sont OK, le scoring devrait fonctionner.
echo.
echo SOLUTIONS SI LE SCORING NE FONCTIONNE PAS:
echo.
echo 1. Demarrer le serveur Python HTTP pour mode rapide:
echo    - Double-cliquer sur: DEMARRER_SERVEUR_PYTHON.bat
echo.
echo 2. Verifier les logs Laravel:
echo    - backend-laravel\storage\logs\laravel.log
echo.
echo 3. Tester manuellement le scoring:
echo    - Ouvrir: http://localhost:8000/api/dossiers
echo.

:end
echo.
pause
