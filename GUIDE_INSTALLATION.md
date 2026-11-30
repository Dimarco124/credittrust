# Guide d'Installation - CrediTrust

## Prérequis

**Logiciels nécessaires:**
- WAMP Server (Windows) ou XAMPP
- Node.js (version 18+)
- Python 3.14+
- Composer (PHP)
- Git (optionnel)

## Installation Rapide

### 1. Base de Données

1. Démarrer WAMP/XAMPP
2. Accéder à phpMyAdmin (http://localhost/phpmyadmin)
3. Créer la base de données `scoring_microfinance`
4. Importer le fichier `database_scoring_microfinance.sql`

### 2. Backend Laravel

```bash
cd backend-laravel
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve
```

Le backend sera accessible sur http://localhost:8000

### 3. Frontend Web

```bash
cd frontend-web
npm install
npm run dev
```

Le frontend sera accessible sur http://localhost:5173

### 4. Python ML (optionnel)

```bash
pip install -r requirements.txt
```

## Configuration

### Fichier .env (Backend)

```env
APP_NAME=CrediTrust
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=scoring_microfinance
DB_USERNAME=root
DB_PASSWORD=

PYTHON_ML_MODEL_PATH=../model_scoring_microfinance_v1.joblib
```

### Fichier api.js (Frontend)

```javascript
const API_BASE_URL = 'http://localhost:8000/api';
```

## Comptes par Défaut

**Administrateur:**
- Identifiant: `admin`
- Mot de passe: `password123`

**Agent:**
- Identifiant: `agent.grace`
- Mot de passe: `grace123`

## Dépannage

**Erreur 401:** Vérifier que le backend est démarré et accessible

**Erreur CORS:** Vérifier la configuration CORS dans `config/cors.php`

**Scoring Python lent:** Normal au premier lancement (chargement du modèle)

## Support

Documentation complète: Voir `NETTOYAGE_FINAL_COMPLET.md`
