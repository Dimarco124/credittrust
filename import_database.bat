@echo off
echo =========================================
echo  IMPORTATION DE LA BASE DE DONNEES
echo =========================================
echo.

REM Chemin vers MySQL de WAMP (ajustez si necessaire)
set MYSQL_PATH=c:\wamp64\bin\mysql\mysql8.0.31\bin\mysql.exe

REM Verification que MySQL existe
if not exist "%MYSQL_PATH%" (
    echo ERREUR: MySQL introuvable a l'emplacement : %MYSQL_PATH%
    echo.
    echo Veuillez verifier le chemin de votre installation WAMP.
    echo Cherchez le fichier mysql.exe dans : c:\wamp64\bin\mysql\
    pause
    exit /b 1
)

echo Importation de la base de donnees...
echo.

"%MYSQL_PATH%" -u root -p < database_scoring_microfinance.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo =========================================
    echo  IMPORTATION REUSSIE !
    echo =========================================
    echo.
    echo La base de donnees "scoring_microfinance" a ete creee.
    echo Vous pouvez maintenant :
    echo   1. Verifier dans phpMyAdmin : http://localhost/phpmyadmin
    echo   2. Lancer les migrations Laravel si necessaire
    echo.
) else (
    echo.
    echo ERREUR lors de l'importation.
    echo Verifiez que WAMP est bien demarre et que MySQL fonctionne.
    echo.
)

pause
