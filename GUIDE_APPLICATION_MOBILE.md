# 📱 GUIDE DE L'APPLICATION MOBILE

## 📋 À PROPOS

L'application mobile est développée avec **React Native + Expo**.

Vous pouvez la tester de **3 façons** :
1. 📱 Sur votre smartphone (Android/iOS) via l'app Expo Go
2. 🌐 Dans votre navigateur web
3. 📲 Sur un émulateur Android/iOS (si installé)

---

## 🚀 INSTALLATION DES DÉPENDANCES

### **Première fois seulement** :

Ouvrez un terminal et installez les dépendances :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
npm install
```

⏱️ Cela prendra quelques minutes...

---

## 🎯 MÉTHODE 1 : TESTER DANS LE NAVIGATEUR (LE PLUS SIMPLE)

### **Étape 1 : Démarrer le backend**

Si pas déjà fait, dans un terminal :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
php artisan serve
```

### **Étape 2 : Démarrer l'app mobile en mode web**

Dans un **nouveau terminal** :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
npm run web
```

### **Étape 3 : Ouvrir le navigateur**

L'application s'ouvrira automatiquement sur : **http://localhost:8081**

---

## 📱 MÉTHODE 2 : TESTER SUR VOTRE SMARTPHONE

### **Prérequis** :

1. **Installez l'app Expo Go** sur votre smartphone :
   - Android : https://play.google.com/store/apps/details?id=host.exp.exponent
   - iOS : https://apps.apple.com/app/expo-go/id982107779

2. **Connectez votre téléphone et votre PC au même réseau WiFi**

### **Étapes** :

1. **Démarrez le backend** (si pas déjà fait)
2. **Lancez Expo** :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
   npm start
   ```

3. **Scannez le QR code** qui apparaît dans le terminal :
   - Android : Utilisez l'app Expo Go pour scanner
   - iOS : Utilisez l'appareil photo natif pour scanner

4. L'application se chargera sur votre téléphone ! 📱

---

## 🖥️ MÉTHODE 3 : ÉMULATEUR ANDROID/iOS (AVANCÉ)

### **Pour Android** :

1. Installez **Android Studio** et configurez un émulateur
2. Lancez l'émulateur
3. Exécutez :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
   npm run android
   ```

### **Pour iOS** (Mac uniquement) :

1. Installez **Xcode**
2. Exécutez :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
   npm run ios
   ```

---

## ⚙️ CONFIGURATION DE L'API

Par défaut, l'application mobile se connecte à l'API backend.

### **Pour tester sur un smartphone réel** :

Vous devrez peut-être modifier l'URL de l'API pour utiliser l'IP de votre PC au lieu de `localhost`.

1. **Trouvez l'IP de votre PC** :
   ```bash
   ipconfig
   ```
   Cherchez l'adresse IPv4 (ex: 192.168.1.100)

2. **Modifiez le fichier de configuration** :
   Ouvrez `mobile-app/src/api/config.js` et remplacez :
   ```javascript
   const API_URL = 'http://localhost:8000/api';
   ```
   Par :
   ```javascript
   const API_URL = 'http://192.168.1.100:8000/api';
   ```
   (Remplacez 192.168.1.100 par votre IP)

3. **Redémarrez l'app mobile**

---

## 🔐 IDENTIFIANTS DE CONNEXION

Utilisez les mêmes identifiants que pour l'application web :

**Administrateur** :
- Identifiant : `admin`
- Mot de passe : `Admin@2026`

**Agent** :
- Identifiant : `agent.grace`
- Mot de passe : `Agent@2026`

---

## 📊 ARCHITECTURE COMPLÈTE DU PROJET

```
scoring-main/
├── backend-laravel/      → API Laravel (Port 8000)
├── frontend-web/         → Interface Web React (Port 5173)
└── mobile-app/          → Application Mobile React Native (Port 8081)
```

---

## ⚠️ DÉPANNAGE

### Erreur "Expo CLI not found"

Installez Expo globalement :
```bash
npm install -g expo-cli
```

### Erreur de connexion à l'API

1. Vérifiez que le backend Laravel tourne sur le port 8000
2. Vérifiez que WAMP est démarré (icône verte)
3. Si vous testez sur smartphone, utilisez l'IP de votre PC au lieu de localhost

### L'app ne se charge pas

1. Fermez le terminal Expo (Ctrl+C)
2. Supprimez le cache :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
   npx expo start -c
   ```
3. Relancez l'app

---

## 🎉 RÉSUMÉ RAPIDE

**Pour tester dans le navigateur** (méthode la plus simple) :

1. Démarrez WAMP (icône verte)
2. Terminal 1 : `cd backend-laravel` puis `php artisan serve`
3. Terminal 2 : `cd mobile-app` puis `npm install` (première fois)
4. Terminal 2 : `npm run web`
5. Ouvrez http://localhost:8081

**Vous avez maintenant 3 interfaces** :
- 🌐 Web : http://localhost:5173
- 📱 Mobile (navigateur) : http://localhost:8081
- 📱 Mobile (smartphone) : via Expo Go
