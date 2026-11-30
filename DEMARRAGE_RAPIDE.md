# 🚀 GUIDE DE DÉMARRAGE RAPIDE

## ✅ CE QUI EST DÉJÀ FAIT

- ✅ Base de données **scoring_microfinance** créée dans WAMP
- ✅ 4 tables importées (users, dossiers, evaluations, api_tokens)
- ⏳ Installation des dépendances Laravel en cours...

---

## 📋 ÉTAPES POUR DÉMARRER L'APPLICATION

### **1. Terminer l'installation du Backend** (si pas encore fini)

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
composer install --ignore-platform-reqs
php artisan key:generate
```

### **2. Vérifier la configuration** (.env)

Le fichier `.env` est déjà créé. Vérifiez que ces lignes sont correctes :

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=scoring_microfinance
DB_USERNAME=root
DB_PASSWORD=
```

### **3. Installer les dépendances Frontend**

Ouvrez un **NOUVEAU terminal** :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\frontend-web
npm install
```

---

## 🎯 DÉMARRER LES SERVEURS

### **Terminal 1 - Backend Laravel :**

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
c
```

➡️ Backend disponible sur : **http://localhost:8000**

### **Terminal 2 - Frontend React :**

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\frontend-web
npm run dev
```

➡️ Frontend disponible sur : **http://localhost:5173**

---

## 🌐 ACCÉDER À L'APPLICATION

1. **Vérifiez que WAMP est démarré** (icône verte)
2. **Démarrez le backend** (Terminal 1)
3. **Démarrez le frontend** (Terminal 2)
4. **Ouvrez votre navigateur** : http://localhost:5173

---

## 🔑 COMPTE DE TEST (À CRÉER)

Pour créer un compte administrateur :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
php artisan tinker
```

Puis dans tinker :

```php
$user = new App\Models\User();
$user->nom_complet = 'Administrateur';
$user->identifiant = 'admin';
$user->email = 'admin@scoring.com';
$user->password = Hash::make('admin123');
$user->role = 'admin';
$user->save();
```

Tapez `exit` pour quitter tinker.

---

## ⚠️ EN CAS DE PROBLÈME

### Erreur "vendor/autoload.php not found"
```bash
composer install --ignore-platform-reqs
```

### Erreur "No application encryption key"
```bash
php artisan key:generate
```

### Port 8000 déjà utilisé
```bash
php artisan serve --port=8001
```

### Port 5173 déjà utilisé
Modifiez `frontend-web/vite.config.js` et changez le port

---

## 📱 ARCHITECTURE DU PROJET

```
scoring-main/
├── backend-laravel/      # API Laravel (PHP)
├── frontend-web/         # Interface React
├── mobile-app/           # Application mobile (optionnel)
├── *.ipynb              # Notebooks Machine Learning
└── model_*.joblib       # Modèle ML entraîné
```

---

## 🆘 CONTACT / AIDE

- Consultez `RAPPORT_COMPLET_ET_EXPLICATION_PROJET.ipynb`
- Consultez `JOURNAL_QUESTIONS_REPONSES.md`
- Vérifiez `backend-laravel/CLAUDE.md` et `AGENTS.md`
