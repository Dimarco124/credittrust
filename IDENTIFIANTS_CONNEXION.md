# 🔐 IDENTIFIANTS DE CONNEXION

## 👤 Compte Administrateur

- **Identifiant** : `admin`
- **Mot de passe** : `Admin@2026`
- **Email** : admin@scoring-microfinance.ci
- **Rôle** : Administrateur (accès complet)

---

## 👤 Compte Agent de Crédit (Actif)

- **Identifiant** : `agent.grace`
- **Mot de passe** : `Agent@2026`
- **Email** : grace.ouattara@scoring-microfinance.ci
- **Rôle** : Agent (création et évaluation de dossiers)

---

## 👤 Compte Agent Désactivé (pour test)

- **Identifiant** : `agent.inactif`
- **Mot de passe** : `Agent@2026`
- **Email** : inactif@scoring-microfinance.ci
- **Rôle** : Agent (compte désactivé - connexion refusée)

---

## 🌐 URL de l'application

**Frontend** : http://localhost:5173
**Backend API** : http://localhost:8000

---

## ⚠️ IMPORTANT

1. **WAMP doit être démarré** (icône verte)
2. **Backend Laravel doit tourner** : `php artisan serve`
3. **Frontend React doit tourner** : `npm run dev`

---

## 🔄 Pour réinitialiser un mot de passe

Si vous devez changer un mot de passe :

```bash
cd c:\wamp64\www\APP_IGL3\scoring-main\backend-laravel
php artisan tinker
```

Puis dans tinker :

```php
$user = App\Models\User::where('identifiant', 'admin')->first();
$user->password = 'NouveauMotDePasse123';
$user->save();
exit
```
