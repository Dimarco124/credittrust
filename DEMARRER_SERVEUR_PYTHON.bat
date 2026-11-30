@echo off
title Serveur Python - Scoring Ultra Rapide
color 0A

echo ============================================================
echo   DEMARRAGE DU SERVEUR PYTHON DE SCORING
echo ============================================================
echo.
echo Ce serveur garde le modele en memoire pour des reponses
echo ultra-rapides (moins de 1 seconde au lieu de 30-60s)
echo.
echo IMPORTANT: Gardez cette fenetre ouverte!
echo ============================================================
echo.

cd backend-laravel\storage\app

echo Installation de Flask (si necessaire)...
pip install flask flask-cors >nul 2>&1

echo.
echo Demarrage du serveur sur http://localhost:5000
echo.

python scoring_server.py

pause
