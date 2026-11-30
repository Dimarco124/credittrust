# Résolution du Problème de Scoring

## ✅ PROBLÈME RÉSOLU

Le scoring ne passait pas car le chemin du modèle était incorrect.

### Solution Appliquée

**Fichier modifié:** `backend-laravel\.env`

**Changement:**
```env
# AVANT (ne fonctionnait pas)
PYTHON_ML_MODEL_PATH=../model_scoring_microfinance_v1.joblib

# APRÈS (fonctionne)
PYTHON_ML_MODEL_PATH=C:\wamp64\www\APP_IGL3\scoring-main\model_scoring_microfinance_v1.joblib
```

## Test de Vérification

Le scoring fonctionne maintenant! Test réussi:

```json
{
  "status": "success",
  "data": {
    "score": 464,
    "niveau_risque": "Moyen",
    "probabilite_defaut_pct": 53.58
  }
}
```

## Comment Utiliser

### Option 1: Mode Direct (Actuel - Lent mais Fonctionne)

**Avantages:**
- ✅ Fonctionne immédiatement
- ✅ Pas besoin de serveur Python

**Inconvénients:**
- ⏱️ Lent (30-60 secondes par scoring)
- 💻 Charge le modèle à chaque fois

**Utilisation:**
1. Remplir le formulaire de dossier
2. Cliquer sur "Enregistrer et Lancer Scoring"
3. **Attendre 30-60 secondes** (c'est normal)
4. Le résultat s'affiche

### Option 2: Mode HTTP (Recommandé - Ultra Rapide)

**Avantages:**
- ⚡ Ultra rapide (< 1 seconde)
- 💪 Pas de timeout
- 🚀 Meilleure expérience utilisateur

**Installation (5 minutes):**

**1. Installer Flask:**
```bash
pip install flask flask-cors
```

**2. Démarrer le serveur:**
```
Double-cliquer sur: DEMARRER_SERVEUR_PYTHON.bat
```

**3. Modifier le .env:**
```env
# Décommenter cette ligne:
PYTHON_ML_HTTP_URL=http://localhost:5000

# Et commenter celle-ci:
# PYTHON_ML_MODEL_PATH=C:\wamp64\www\APP_IGL3\scoring-main\model_scoring_microfinance_v1.joblib
```

**4. Redémarrer Laravel:**
```bash
# Arrêter le serveur (Ctrl+C) puis:
php artisan serve
```

**5. Tester:**
- Créer un dossier
- Cliquer sur "Enregistrer et Lancer Scoring"
- **Résultat en < 1 seconde!** ⚡

## Dépannage

### Le scoring ne passe toujours pas

**Vérifier:**

1. **Le modèle existe-t-il?**
```bash
dir model_scoring_microfinance_v1.joblib
```
Doit retourner le fichier.

2. **Python est-il installé?**
```bash
python --version
```
Doit afficher: Python 3.14.x

3. **Les packages Python sont-ils installés?**
```bash
python -c "import sklearn, pandas, numpy, joblib; print('OK')"
```
Doit afficher: OK

4. **Le chemin dans .env est-il correct?**
```bash
type backend-laravel\.env | findstr PYTHON
```
Doit afficher le bon chemin absolu.

### Erreur "ModuleNotFoundError"

**Solution:**
```bash
pip install pandas numpy scikit-learn joblib
```

### Erreur "OpenBLAS"

**Solution:**
Le fichier `.env` a déjà la configuration correcte.
Si le problème persiste, utilisez le Mode HTTP (Option 2).

### Le scoring est trop lent

**Solution:**
Passer au Mode HTTP (voir Option 2 ci-dessus).
Gain de temps: 30-60s → < 1s

## Fichiers de Configuration

### backend-laravel\.env

```env
# Configuration actuelle (Mode Direct)
PYTHON_ML_MODEL_PATH=C:\wamp64\www\APP_IGL3\scoring-main\model_scoring_microfinance_v1.joblib

# Pour passer en Mode HTTP (recommandé):
# 1. Démarrer DEMARRER_SERVEUR_PYTHON.bat
# 2. Décommenter la ligne ci-dessous:
# PYTHON_ML_HTTP_URL=http://localhost:5000
# 3. Commenter la ligne PYTHON_ML_MODEL_PATH
```

## Logs de Débogage

Pour voir ce qui se passe:

**1. Logs Laravel:**
```bash
tail -f backend-laravel\storage\logs\laravel.log
```

**2. Logs Python (Mode HTTP):**
Le serveur Python affiche les logs dans sa console.

## Tests Manuels

### Test du Script Python:

```bash
echo {"age":34,"sexe":"M","ville":"Abidjan","activite":"commerce","revenu_mensuel_estime_fcfa":150000,"anciennete_mobile_money_mois":24,"volume_mm_mensuel_fcfa":200000,"factures_cie_sodeci_payees_pct":0.9,"nb_credits_anterieurs":2,"montant_demande_fcfa":500000,"duree_mois":12} | python backend-laravel\storage\app\predict_bridge.py C:\wamp64\www\APP_IGL3\scoring-main\model_scoring_microfinance_v1.joblib
```

**Résultat attendu:**
```json
{"status": "success", "data": {"score": 464, ...}}
```

### Test du Serveur HTTP:

**1. Démarrer le serveur:**
```bash
python backend-laravel\storage\app\scoring_server.py
```

**2. Tester l'endpoint:**
```bash
curl http://localhost:5000/health
```

**Résultat attendu:**
```json
{"status": "ok", "model_loaded": true}
```

## Checklist de Validation

Avant d'utiliser le scoring:

- [x] Modèle .joblib existe
- [x] Python 3.14+ installé
- [x] Packages Python installés (pandas, sklearn, etc.)
- [x] Chemin du modèle correct dans .env
- [ ] Mode HTTP activé (optionnel mais recommandé)
- [ ] Serveur Python démarré (si Mode HTTP)

## Support

### Documentation Complète
- **ACCELERATION_SCORING.md** - Guide du Mode HTTP
- **GUIDE_INSTALLATION.md** - Installation complète
- **README_FINAL.md** - Vue d'ensemble

### Problèmes Courants Résolus
✅ Chemin du modèle incorrect → RÉSOLU
✅ Scoring trop lent → Solution: Mode HTTP
✅ Erreur OpenBLAS → Configuration OK

## Résumé

Le scoring fonctionne maintenant avec le Mode Direct.

**Pour une utilisation professionnelle:**
→ Passer au Mode HTTP pour des réponses en < 1 seconde

**Le problème est résolu!** ✅

---

**Date:** 28 Novembre 2026
**Statut:** ✅ FONCTIONNEL
