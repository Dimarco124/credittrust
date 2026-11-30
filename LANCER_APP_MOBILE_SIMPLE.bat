@echo off
title Application Mobile CrediTrust
color 0B

echo ============================================================
echo   LANCEMENT DE L'APPLICATION MOBILE CrediTrust
echo ============================================================
echo.
echo Cette commande va demarrer l'application mobile React Native
echo.
echo IMPORTANT: Gardez cette fenetre ouverte!
echo ============================================================
echo.

cd mobile-app

echo Nettoyage du cache...
echo.
npx expo start --clear

echo.
echo Serveur demarre!
echo Scannez le QR code avec l'app Expo Go sur votre telephone
echo ou appuyez sur 'w' pour ouvrir dans le navigateur
echo.

pause
