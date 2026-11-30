# 📱 LANCER L'APPLICATION MOBILE - GUIDE RAPIDE

## ✅ INSTALLATION TERMINÉE

Les dépendances de l'application mobile sont maintenant installées !

---

## 🚀 DÉMARRAGE RAPIDE

### **Méthode 1 : Mode Web (dans le navigateur)** - LE PLUS SIMPLE

#### Étape 1 : Démarrer le backend (si pas déjà fait)
Terminal 1 :
```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
php artisan serve
```

#### Étape 2 : Démarrer l'app mobile en mode web
Terminal 2 :
```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
npm run web
```

#### Étape 3 : Ouvrir le navigateur
L'application s'ouvrira automatiquement sur : **http://localhost:8081**

---

### **Méthode 2 : Sur votre smartphone** (via Expo Go)

#### Prérequis :
1. Installez **Expo Go** sur votre smartphone :
   - Android : https://play.google.com/store/apps/details?id=host.exp.exponent
   - iOS : https://apps.apple.com/app/expo-go/id982107779

2. Connectez votre téléphone et votre PC au **même réseau WiFi**

#### Étapes :

1. **Démarrez le backend** (Terminal 1) :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
   php artisan serve
   ```

2. **Trouvez l'IP de votre PC** :
   ```bash
   ipconfig
   ```
   Notez l'adresse IPv4 (ex: 192.168.1.100)

3. **Démarrez Expo** (Terminal 2) :
   ```bash
   cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app
   npm start
   ```

4. **Scannez le QR code** affiché dans le terminal :
   - Android : Utilisez l'app Expo Go
   - iOS : Utilisez l'appareil photo

5. **L'application se charge** sur votre téléphone ! 📱

⚠️ **Important** : Si l'app ne se connecte pas à l'API, vous devrez modifier l'URL dans le code (voir ci-dessous).

---

## ⚙️ MODIFIER L'URL DE L'API (pour smartphone)

Si vous testez sur un smartphone réel, vous devez utiliser l'IP de votre PC au lieu de `localhost`.

### **Trouver votre IP** :
```bash
ipconfig
```
Cherchez "Adresse IPv4" (ex: 192.168.1.100)

### **Modifier le fichier** :

Ouvrez `mobile-app/src/api/client.js` et changez la ligne 4 :

**Avant** :
```javascript
let currentApiBaseUrl = 'http://127.0.0.1:8000/api';
```

**Après** (remplacez par VOTRE IP) :
```javascript
let currentApiBaseUrl = 'http://192.168.1.100:8000/api';
```

Puis **redémarrez l'app mobile** (Ctrl+C puis `npm start`)

---

## 🔐 IDENTIFIANTS DE CONNEXION

**Administrateur** :
- Identifiant : `admin`
- Mot de passe : `Admin@2026`

**Agent** :
- Identifiant : `agent.grace`
- Mot de passe : `Agent@2026`

---

## 📊 VOUS AVEZ MAINTENANT 3 INTERFACES !

1. 🌐 **Web (desktop)** : http://localhost:5173
   ```bash
   cd frontend-web
   npm run dev
   ```

2. 📱 **Mobile (navigateur)** : http://localhost:8081
   ```bash
   cd mobile-app
   npm run web
   ```

3. 📱 **Mobile (smartphone)** : via Expo Go
   ```bash
   cd mobile-app
   npm start
   ```

---

## ⚠️ DÉPANNAGE

### L'app mobile ne démarre pas
```bash
cd mobile-app
npx expo start -c
```
(Cela vide le cache et redémarre)

### Erreur "Expo CLI not found"
```bash
npm install -g expo-cli
```

### L'app ne se connecte pas au backend
1. Vérifiez que le backend tourne : http://localhost:8000
2. Vérifiez que WAMP est démarré (icône verte)
3. Si sur smartphone, utilisez l'IP de votre PC au lieu de localhost

### Port 8081 déjà utilisé
```bash
npx expo start --port 8082
```

---

## 🎉 COMMANDES RAPIDES

**Tout démarrer** :

Terminal 1 (Backend) :
```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel && php artisan serve
```

Terminal 2 (App mobile web) :
```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\mobile-app && npm run web
```

**Ouvrez** : http://localhost:8081 🚀
