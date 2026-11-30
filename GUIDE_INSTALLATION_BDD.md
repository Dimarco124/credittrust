# 🗄️ GUIDE D'INSTALLATION DE LA BASE DE DONNÉES

## ⚠️ PROBLÈME DÉTECTÉ
Votre disque C: est **PLEIN** (0 octets libres). Vous devez libérer de l'espace avant de continuer !

### Actions recommandées :
1. Vider la corbeille Windows
2. Supprimer les fichiers temporaires (Touche Windows + R → `temp` → Supprimer tout)
3. Nettoyer le disque (Clic droit sur C: → Propriétés → Nettoyage de disque)
4. Désinstaller les programmes inutiles

---

## 📋 MÉTHODE 1 : Via phpMyAdmin (RECOMMANDÉ)

### Étape 1 : Vérifier que WAMP est démarré
- L'icône WAMP doit être **VERTE** dans la barre des tâches
- Si elle est rouge ou orange, cliquez dessus → "Démarrer tous les services"

### Étape 2 : Ouvrir phpMyAdmin
1. Ouvrez votre navigateur
2. Allez sur : **http://localhost/phpmyadmin**
3. Connectez-vous (généralement pas de mot de passe pour "root")

### Étape 3 : Importer le fichier SQL
1. Cliquez sur l'onglet **"Importer"** en haut
2. Cliquez sur **"Choisir un fichier"**
3. Sélectionnez : `c:\wamp64\www\APP_IGL3\scoring-main\database_scoring_microfinance.sql`
4. Faites défiler vers le bas et cliquez sur **"Exécuter"**
5. Attendez quelques secondes

### Étape 4 : Vérification
- Dans le menu de gauche, vous devriez voir la base **"scoring_microfinance"**
- Cliquez dessus pour voir les 4 tables :
  - ✅ users
  - ✅ dossiers
  - ✅ evaluations
  - ✅ api_tokens

---

## 📋 MÉTHODE 2 : Via ligne de commande (ALTERNATIVE)

### Ouvrez l'invite de commandes (CMD, pas PowerShell) :
```cmd
cd c:\wamp64\www\APP_IGL3\scoring-main
c:\wamp64\bin\mysql\mysql8.0.31\bin\mysql.exe -u root < database_scoring_microfinance.sql
```

---

## ✅ PROCHAINES ÉTAPES APRÈS L'IMPORT

Une fois la base de données créée :

### 1. Configurer Laravel
```bash
cd backend-laravel
composer install
php artisan key:generate
```

### 2. Vérifier la connexion
Ouvrez `backend-laravel\.env` et vérifiez :
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=scoring_microfinance
DB_USERNAME=root
DB_PASSWORD=
```

### 3. Tester la connexion
```bash
php artisan migrate:status
```

---

## 🆘 EN CAS DE PROBLÈME

### Erreur : "Access denied"
→ Vérifiez le mot de passe MySQL dans phpMyAdmin

### Erreur : "Database doesn't exist"
→ Créez d'abord la base manuellement dans phpMyAdmin

### Erreur : "Disk is full"
→ **LIBÉREZ DE L'ESPACE SUR VOTRE DISQUE C: !**

---

## 📞 CONTACT
Pour toute question, consultez les fichiers :
- `README.md`
- `RAPPORT_COMPLET_ET_EXPLICATION_PROJET.ipynb`
