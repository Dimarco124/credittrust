# 🏦 CrediTrust — Plateforme de Scoring de Crédit pour la Microfinance

> **Système d'Aide à la Décision d'Octroi de Crédit**  
> République de Côte d'Ivoire  
> Modèle de Machine Learning supervisé (Scikit-Learn) • API REST Laravel 11 • Frontend React 18 / TailwindCSS

---

## 📋 Présentation du Projet

CrediTrust est une solution numérique d'évaluation automatique et explicable du risque de crédit pour les Institutions de Microfinance (SFD) en zone UEMOA. Elle s'appuie sur un modèle de Machine Learning combinant les données sociodémographiques classiques et des **données financières alternatives ivoiriennes** (Mobile Money Orange/MTN/Moov, factures d'eau et d'électricité CIE / SODECI).

### 🧱 Architecture de la Solution

```
Projet-scoring/
├── backend-laravel/                     # API REST Backend (Laravel 11, PHP 8.2+)
│   ├── app/Http/Controllers/Api/        # Contrôleurs Dossiers, Scoring, Auth, Users
│   ├── app/Services/                    # Service d'exécution du modèle Python
│   ├── database/migrations/             # Schémas de base de données (MySQL)
│   └── database/seeders/                # Jeux de données d'initialisation
│
├── frontend-web/                        # Application Web Moderne (React 18 + Vite)
│   ├── src/App.jsx                      # Interface principale (Dashboard, Dossiers, Formulaires)
│   ├── src/styles.css                   # Styles personnalisés (Charte graphique, Tableaux)
│   └── public/                          # Logos et polices typographiques
│
├── mobile-app/                          # Application Mobile (React Native / Expo)
│
├── entrainement_scoring_microfinance.ipynb # Notebook d'entraînement initial du modèle
├── RAPPORT_COMPLET_ET_EXPLICATION_PROJET.ipynb # Master Notebook détaillé expliquant tout le projet
├── model_scoring_microfinance_v1.joblib    # Modèle ML sérialisé (Régression Logistique Équilibrée)
├── 19_finance_credit_microfinance.csv      # Dataset officiel (1 200 dossiers)
├── database_scoring_microfinance.sql       # Sauvegarde SQL complète de la base
├── JOURNAL_QUESTIONS_REPONSES.md           # Journal de bord de toutes les étapes et décisions
├── requirements.txt                        # Dépendances Python requises
└── README.md                               # Guide d'installation et de démarrage
```

---

## 🚀 Guide d'Installation pour continuer le projet

Suis ces étapes simples pour faire fonctionner le projet sur ton ordinateur :

### 1. Prérequis sur votre machine
- **Git** installé
- **Node.js** (v18 ou supérieur) & **npm**
- **PHP** (v8.2 ou supérieur) & **Composer**
- **MySQL** (ex: via WampServer, XAMPP ou Laragon)
- **Python** (v3.10 ou supérieur)

---

### 2. Cloner le projet depuis GitHub
```bash
git clone https://github.com/Dimarco124/scoring.git
cd scoring
```

---

### 3. Installation et Lancement du Backend (Laravel)

1. **Se placer dans le dossier backend :**
   ```bash
   cd backend-laravel
   ```

2. **Installer les dépendances PHP :**
   ```bash
   composer install
   ```

3. **Configurer l'environnement :**
   - Crée le fichier `.env` en copiant l'exemple :
     ```bash
     cp .env.example .env
     ```
   - Ouvre le fichier `.env` et renseigne tes identifiants MySQL (par exemple `DB_DATABASE=scoring_microfinance`, `DB_USERNAME=root`, `DB_PASSWORD=`).
   - Crée la base de données vide `scoring_microfinance` dans ton phpMyAdmin / MySQL.

4. **Générer la clé d'application et exécuter les migrations + données de test :**
   ```bash
   php artisan key:generate
   php artisan migrate --seed
   ```
   *(La commande seed crée automatiquement l'administrateur, les agents et des dossiers de test).*

5. **Démarrer le serveur Laravel :**
   ```bash
   php artisan serve
   ```
   👉 L'API sera disponible sur : `http://127.0.0.1:8000`

---

### 4. Installation et Lancement du Frontend Web (React)

1. **Ouvrir un nouveau terminal et se placer dans le frontend :**
   ```bash
   cd frontend-web
   ```

2. **Installer les dépendances Node.js :**
   ```bash
   npm install
   ```

3. **Lancer le serveur de développement Vite :**
   ```bash
   npm run dev
   ```
   👉 L'application Web sera accessible sur : `http://localhost:5173`

---

### 5. Environnement Python (Machine Learning)

Le modèle de scoring fonctionne directement avec Python :
```bash
# À la racine du projet :
pip install -r requirements.txt
```

---

## 🔑 Identifiants de Connexion par Défaut

Lors de ta première connexion sur `http://localhost:5173` :

| Rôle | Identifiant / E-mail | Mot de passe | Privilèges |
| :--- | :--- | :--- | :--- |
| **Administrateur Général** | `admin` *(ou admin@microfinance.com)* | `admin123` | Accès total, gestion des utilisateurs, modèle IA, audits |
| **Agent de Crédit** | `konan` *(ou agent.kone)* | `agent123` | Création de dossiers, calcul de score, consultation |

---

## 📖 Ressources & Documentation Clés

- **`JOURNAL_QUESTIONS_REPONSES.md`** : Historique complet de toutes les questions, réponses et évolutions architecturales du projet.
- **`RAPPORT_COMPLET_ET_EXPLICATION_PROJET.ipynb`** : Notebook interactif expliquant tout le projet étape par étape de A à Z (EDA, préparation des données, entraînement, comparaison des modèles, métriques AUC/Recall, matrice de confusion).
