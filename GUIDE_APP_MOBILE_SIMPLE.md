# Guide Application Mobile - CrediTrust

## ✅ Installation Terminée

L'installation est complète. Les warnings de sécurité sont normaux en développement et ne bloquent pas l'application.

## 🚀 Lancement Rapide

### Méthode 1: Script Automatique (Recommandé)

**Double-cliquer sur:**
```
LANCER_APP_MOBILE_SIMPLE.bat
```

### Méthode 2: Commande Manuelle

```bash
cd mobile-app
npx expo start
```

## 📱 Tester l'Application

### Option A: Sur Votre Téléphone (Recommandé)

**1. Installer Expo Go:**
- Android: https://play.google.com/store/apps/details?id=host.exp.exponent
- iOS: https://apps.apple.com/app/expo-go/id982107779

**2. Lancer l'app:**
```
npx expo start
```

**3. Scanner le QR code:**
- Ouvrir Expo Go sur votre téléphone
- Scanner le QR code qui s'affiche dans le terminal

**4. L'application se charge automatiquement!**

### Option B: Dans le Navigateur

**1. Lancer:**
```bash
npx expo start
```

**2. Appuyer sur `w` dans le terminal**

**3. L'application s'ouvre dans votre navigateur**

### Option C: Émulateur Android/iOS

**Android Studio requis pour Android**
**Xcode requis pour iOS (Mac uniquement)**

```bash
npx expo start
# Puis appuyer sur 'a' pour Android ou 'i' pour iOS
```

## 🔧 Configuration de l'API

L'application mobile doit se connecter au backend Laravel.

### Fichier à Modifier: `mobile-app/src/api.js`

```javascript
// Si vous testez sur votre téléphone:
const API_BASE_URL = 'http://[VOTRE_IP]:8000/api';

// Exemple: 
// const API_BASE_URL = 'http://192.168.1.10:8000/api';

// Si vous testez dans le navigateur:
const API_BASE_URL = 'http://localhost:8000/api';
```

### Trouver Votre Adresse IP

**Windows:**
```bash
ipconfig
# Chercher "Adresse IPv4" (ex: 192.168.1.10)
```

## 📊 Fonctionnalités de l'App Mobile

### Pour les Agents Terrain

**1. Connexion:**
- Identifiant: `agent.grace`
- Mot de passe: `grace123`

**2. Liste des Dossiers:**
- Voir tous les dossiers
- Rechercher par nom/référence
- Filtrer par statut/risque

**3. Création de Dossier:**
- Formulaire optimisé pour mobile
- Validation en temps réel
- Enregistrement local si offline

**4. Scoring:**
- Lancer le scoring Python
- Résultat en < 1 seconde (si serveur HTTP actif)
- Affichage du score sur jauge 0-1000

**5. Détail du Dossier:**
- Voir toutes les informations
- Historique des évaluations
- Plan de remboursement avec intérêts

## ⚠️ Warnings de Sécurité (npm audit)

Les warnings affichés sont:

```
20 vulnerabilities (15 moderate, 4 high, 1 critical)
```

**Ce n'est PAS un problème pour:**
- ✅ Développement local
- ✅ Tests
- ✅ Démonstration

**Correction (optionnelle):**
```bash
npm audit fix --force
```

**Note:** Certaines corrections peuvent casser l'application. Testez après correction.

## 🔄 Mise à Jour des Dépendances

Si vous voulez mettre à jour:

```bash
cd mobile-app
npm update
```

## 🎨 Personnalisation

### Changer le Logo

**Fichier:** `mobile-app/assets/icon.png`
**Taille:** 1024x1024 px

### Changer les Couleurs

**Fichier:** `mobile-app/App.js`

Chercher:
```javascript
const colors = {
  primary: '#B45309',
  secondary: '#EAB308',
  // ...
}
```

### Changer le Nom de l'App

**Fichier:** `mobile-app/app.json`

```json
{
  "expo": {
    "name": "CrediTrust",
    "slug": "CrediTrust-mobile"
  }
}
```

## 📦 Build pour Production

### Android APK

```bash
cd mobile-app
npx eas build --platform android --profile preview
```

### iOS App

```bash
cd mobile-app
npx eas build --platform ios --profile preview
```

**Note:** Nécessite un compte Expo (gratuit)

## 🐛 Dépannage

### L'app ne se connecte pas au backend

**Vérifier:**
1. Le backend Laravel est démarré (`php artisan serve`)
2. L'URL dans `api.js` est correcte
3. Votre téléphone est sur le même réseau Wi-Fi
4. Le firewall Windows autorise le port 8000

**Ouvrir le port 8000:**
```bash
netsh advfirewall firewall add rule name="Laravel" dir=in action=allow protocol=TCP localport=8000
```

### Expo ne démarre pas

**Solution:**
```bash
npm install -g expo-cli
npx expo start --clear
```

### Erreur "Metro Bundler"

**Solution:**
```bash
npx expo start --clear
# Ou
npx expo start --reset-cache
```

### L'app est lente

**Vérifier:**
1. Le serveur Python HTTP est démarré (scoring rapide)
2. La connexion réseau est stable
3. Pas trop d'applications ouvertes sur le téléphone

## 📱 Prérequis Téléphone

### Android
- Version: 5.0 (Lollipop) ou supérieur
- RAM: 2 GB minimum
- Stockage: 100 MB libre

### iOS
- Version: iOS 11 ou supérieur
- RAM: 2 GB minimum
- Stockage: 100 MB libre

## ✅ Checklist de Test

Avant de livrer au client:

- [ ] L'app se lance sans erreur
- [ ] Connexion fonctionne
- [ ] Liste des dossiers s'affiche
- [ ] Création de dossier OK
- [ ] Scoring fonctionne (< 1s si serveur HTTP actif)
- [ ] Détail du dossier complet
- [ ] Logo personnalisé
- [ ] Couleurs de marque
- [ ] Nom d'application correct

## 🎯 Pour Démo Client

**Préparation (15 min avant):**

1. ✅ Backend Laravel démarré
2. ✅ Serveur Python HTTP démarré (scoring rapide)
3. ✅ App mobile lancée (Expo)
4. ✅ Téléphone connecté au même Wi-Fi
5. ✅ Dossiers de test créés dans le backend
6. ✅ Compte agent prêt (agent.grace / grace123)

**Démo (5-10 min):**

1. Montrer la connexion
2. Lister les dossiers
3. Créer un nouveau dossier en direct
4. Lancer le scoring (résultat en < 1s)
5. Montrer le plan de remboursement avec intérêts
6. Expliquer l'utilité pour agents terrain

## 📚 Documentation Complète

- **GUIDE_APPLICATION_MOBILE.md** - Guide détaillé
- **README_FINAL.md** - Vue d'ensemble
- **ACCELERATION_SCORING.md** - Scoring ultra-rapide

## 🎉 Résumé

L'application mobile est **prête** et **fonctionnelle**!

Les warnings npm sont normaux et n'empêchent pas l'utilisation.

**Pour lancer:**
```
Double-cliquer sur: LANCER_APP_MOBILE_SIMPLE.bat
```

---

**Date:** 28 Novembre 2026
**Statut:** ✅ OPÉRATIONNEL
