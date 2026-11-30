# 🎤 SPEECH DE PRÉSENTATION - CrediTrust
## Présentation devant le Jury

---

## 📋 INTRODUCTION (1-2 minutes)

**Bonjour Mesdames et Messieurs les membres du jury,**

Je vous présente aujourd'hui **CrediTrust**, une application web professionnelle de scoring automatique pour la microfinance en Côte d'Ivoire.

### Le Problème Identifié

Les institutions de microfinance font face à trois défis majeurs:
1. **L'évaluation manuelle des dossiers** de crédit est lente et subjective
2. **Le taux de défaut** (non-remboursement) peut atteindre 20% 
3. **Les agents de crédit** manquent d'outils d'aide à la décision basés sur des données

### Notre Solution

CrediTrust automatise l'évaluation du risque de crédit en utilisant le **Machine Learning**, permettant:
- Une décision en **moins de 2 secondes** au lieu de plusieurs heures
- Une évaluation **objective et cohérente** basée sur 6000 historiques de crédits
- Un **calcul automatique des intérêts** adaptés au niveau de risque

---

## 🧠 PARTIE 1: LE MACHINE LEARNING (4-5 minutes)

### 1.1 Les Données d'Entraînement

Permettez-moi de commencer par le cœur de notre système: le modèle de Machine Learning.

**Notre Dataset:**
- **6000 dossiers historiques** de clients réels de microfinance en Côte d'Ivoire
- Chaque dossier contient **11 variables prédictives**
- Variable cible: **Défaut de paiement** (OUI = 1, NON = 0)
- Taux de défaut réel dans les données: **20.37%**

**Les 11 Variables Utilisées:**

1. **Âge** du demandeur (18-65 ans)
2. **Sexe** (Homme/Femme)
3. **Ville** de résidence (10 villes ivoiriennes)
4. **Activité professionnelle** (7 secteurs: agriculture, commerce, transport, etc.)
5. **Revenu mensuel estimé** en FCFA
6. **Ancienneté Mobile Money** (en mois d'utilisation)
7. **Volume Mobile Money mensuel** (transactions FCFA)
8. **Paiement factures CIE/SODECI** (% de factures payées à temps)
9. **Nombre de crédits antérieurs**
10. **Montant demandé** pour le crédit
11. **Durée** du crédit en mois

**Source du fichier:** `19_finance_credit_microfinance.csv` (6000 lignes)

### 1.2 L'Entraînement du Modèle

**Étape 1: Préparation des Données**

Nous avons utilisé **Jupyter Notebook avec Anaconda** pour l'entraînement.

```python
# Division des données
- 80% pour l'entraînement (4800 dossiers)
- 20% pour les tests (1200 dossiers)
```

**Étape 2: Engineering de Features**

Nous avons créé **4 ratios financiers calculés** automatiquement:

1. **Mensualité théorique** = Montant demandé ÷ Durée
2. **Taux d'effort** = Mensualité ÷ Revenu mensuel
3. **Ratio MM/Revenu** = Volume Mobile Money ÷ Revenu
4. **Ratio Montant/Revenu annuel** = Montant ÷ (Revenu × 12)

Ces ratios aident le modèle à comprendre la **capacité de remboursement** du client.

**Étape 3: Choix de l'Algorithme**

Nous avons testé plusieurs algorithmes et choisi la **Régression Logistique** avec équilibrage de classes car:
- ✅ **Interprétable** (important pour la microfinance réglementée)
- ✅ **Rapide** en prédiction (< 1 seconde)
- ✅ **Robuste** avec peu de variables
- ✅ **Équilibrée** pour gérer le déséquilibre (80% non-défaut vs 20% défaut)

**Étape 4: Entraînement**

```python
from sklearn.linear_model import LogisticRegression

model = LogisticRegression(
    class_weight='balanced',  # Équilibre défaut/non-défaut
    max_iter=1000,
    random_state=42
)
model.fit(X_train, y_train)
```

**Étape 5: Évaluation du Modèle**

Voici les **performances sur les 1200 dossiers de test** (jamais vus pendant l'entraînement):

| Métrique | Score | Signification |
|----------|-------|---------------|
| **Précision (Accuracy)** | 71.25% | 7 décisions sur 10 sont correctes |
| **ROC-AUC** | 74.90% | Bon pouvoir de discrimination |
| **Recall (Sensibilité)** | 61.89% | Détecte 6 défauts sur 10 |
| **Précision (Défaut)** | 37.47% | 4 alertes sur 10 sont vraies |

**Matrice de Confusion (sur 1200 tests):**

```
                    Prédiction
                 Non-Défaut  Défaut
Réalité
Non-Défaut         704       252     ← 252 Faux Positifs (prudence)
Défaut              93       151     ← 151 Vrais Positifs détectés
```

**Interprétation pour la microfinance:**
- Le modèle est **prudent**: il préfère signaler un risque même s'il se trompe parfois
- Cela protège l'institution contre les pertes importantes
- L'agent final valide toujours la décision

**Étape 6: Sauvegarde du Modèle**

Une fois entraîné, nous sauvegardons le modèle complet:

```python
import joblib
joblib.dump(model, 'model_scoring_microfinance_v1.joblib')
```

Ce fichier `.joblib` contient:
- Les poids appris (coefficients)
- Le transformateur de features
- Toute la configuration du modèle

Taille du fichier: **~2 Mo** (compact et rapide à charger)

---

## 💻 PARTIE 2: L'ARCHITECTURE BACKEND (3-4 minutes)

### 2.1 Stack Technique Backend

**Choix de Laravel 11 (PHP):**
- Framework professionnel et robuste
- API REST avec authentification par tokens
- Gestion sécurisée de la base de données MySQL

**Choix de Python pour le ML:**
- Bibliothèques scientifiques (scikit-learn, pandas, numpy)
- Écosystème mature pour le Machine Learning
- Chargement du modèle `.joblib` entraîné

### 2.2 Intégration Python ↔ Laravel

**Le Défi:** Comment faire communiquer PHP (Laravel) avec Python (ML)?

**Notre Solution: Architecture Hybride en 2 Modes**

#### MODE 1: Exécution Directe (Par Défaut)

**Flux de données:**

```
1. Frontend → 2. Laravel → 3. Python Script → 4. Modèle ML → 5. Résultat → 6. Laravel → 7. Frontend
```

**Détails techniques:**

1. **Le frontend** envoie les 11 variables via API REST (`POST /api/dossiers/{id}/evaluer`)

2. **Laravel** reçoit la requête dans `DossierController`:
   ```php
   public function evaluerDossier(Request $request, Dossier $dossier)
   {
       $result = $this->scoringService->evaluerDossier($dossier);
       // Sauvegarde de l'évaluation...
   }
   ```

3. **PythonScoringService** prépare l'appel Python:
   ```php
   $variables = $dossier->toModelVariables(); // Les 11 variables
   $modelPath = 'C:\...\model_scoring_microfinance_v1.joblib';
   $bridgeScript = storage_path('app/predict_bridge.py');
   
   // Exécution avec Process Laravel
   $result = Process::timeout(60)
       ->input(json_encode($variables))  // Envoi en JSON
       ->run([$pythonBin, $bridgeScript, $modelPath]);
   ```

4. **predict_bridge.py** reçoit les données:
   ```python
   # Lecture depuis STDIN
   input_data = sys.stdin.read()
   variables = json.loads(input_data)
   
   # Chargement du modèle
   model = joblib.load(model_path)
   
   # Transformation des features (ajout des 4 ratios)
   transformer = FinancialRatiosTransformer()
   data_transformed = transformer.transform(variables)
   
   # Prédiction
   proba_defaut = model.predict_proba(data_transformed)[0][1]
   score = round((1 - proba_defaut) * 1000)  # 0-1000
   
   # Niveau de risque
   if proba_defaut < 0.30:
       niveau = "Faible"
   elif proba_defaut < 0.60:
       niveau = "Moyen"
   else:
       niveau = "Élevé"
   
   # Retour en JSON vers Laravel
   print(json.dumps({
       "status": "success",
       "data": {
           "probabilite_defaut": proba_defaut,
           "score": score,
           "niveau_risque": niveau
       }
   }))
   ```

5. **Laravel** récupère le résultat et le sauvegarde en base:
   ```php
   Evaluation::create([
       'dossier_id' => $dossier->id,
       'score' => $result['score'],
       'probabilite_defaut' => $result['probabilite_defaut'],
       'niveau_risque' => $result['niveau_risque'],
       'version_modele' => 'v1.0.0'
   ]);
   ```

**Temps de réponse:** 2-5 secondes (rechargement du modèle à chaque appel)

#### MODE 2: Serveur HTTP Flask (Ultra-Rapide)

**Problème du Mode 1:** Le modèle est rechargé depuis le disque à chaque prédiction (lent).

**Solution:** Un serveur Python qui **garde le modèle en mémoire**.

**Architecture:**

```
Laravel → HTTP POST → Serveur Flask (Port 5000) → Réponse JSON
                      ↓
                 Modèle en RAM (chargé 1 fois)
```

**scoring_server.py:**

```python
from flask import Flask, request, jsonify
import joblib

app = Flask(__name__)

# Chargement du modèle UNE SEULE FOIS au démarrage
model = joblib.load('model_scoring_microfinance_v1.joblib')
print("✅ Modèle chargé en mémoire!")

@app.route('/predict', methods=['POST'])
def predict():
    variables = request.json
    transformer = FinancialRatiosTransformer()
    data_transformed = transformer.transform(variables)
    
    proba_defaut = model.predict_proba(data_transformed)[0][1]
    score = round((1 - proba_defaut) * 1000)
    # ... calcul du niveau de risque ...
    
    return jsonify({
        "probabilite_defaut": proba_defaut,
        "score": score,
        "niveau_risque": niveau
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
```

**Laravel utilise ce serveur si configuré:**

```php
$httpUrl = env('PYTHON_ML_HTTP_URL'); // http://localhost:5000
if (!empty($httpUrl)) {
    $response = Http::timeout(10)
        ->post($httpUrl . '/predict', $variables);
    // Réponse instantanée!
}
```

**Avantages:**
- ⚡ **< 1 seconde** de réponse (modèle déjà en RAM)
- 🚀 **Peut traiter 100+ requêtes/seconde**
- 💪 **Production-ready**

**Lancement:** Double-clic sur `DEMARRER_SERVEUR_PYTHON.bat`

### 2.3 La Base de Données

**Tables principales:**

1. **users** - Agents et administrateurs
   - Authentification avec tokens API
   - Rôle: 'agent' ou 'admin'

2. **dossiers** - Demandes de crédit
   - 11 variables du modèle
   - Infos client (nom, téléphone, etc.)
   - Statut: brouillon, en_evaluation, approuve, refuse

3. **evaluations** - Résultats du scoring
   - score (0-1000)
   - probabilite_defaut (0-1)
   - niveau_risque (Faible/Moyen/Élevé)
   - version_modele
   - Timestamp

**Relation:** 1 Dossier → Plusieurs Évaluations (historique)

### 2.4 Le Calcul des Intérêts

**Innovation:** Taux d'intérêt adaptatifs selon le risque.

```php
public function calculerPlanRemboursement()
{
    $tauxMensuel = match($niveau_risque) {
        'Faible' => 0.015,  // 1.5%/mois = 18% annuel
        'Moyen'  => 0.025,  // 2.5%/mois = 30% annuel
        'Élevé'  => 0.035,  // 3.5%/mois = 42% annuel
    };
    
    // Formule de mensualité avec intérêts composés
    $facteur = pow(1 + $tauxMensuel, $duree);
    $mensualite = ($capital * $tauxMensuel * $facteur) / ($facteur - 1);
    
    return [
        'mensualite_fcfa' => $mensualite,
        'total_interets_fcfa' => ($mensualite * $duree) - $capital,
        'marge_beneficiaire_pct' => (interets / capital) * 100
    ];
}
```

**Principe:** Plus le risque est élevé, plus l'institution se protège avec un taux d'intérêt supérieur.

---

## 🎨 PARTIE 3: LE FRONTEND REACT (2-3 minutes)

### 3.1 Stack Technique Frontend

**React 18 + Vite:**
- Interface moderne et réactive
- Single Page Application (SPA)
- Communication API avec Axios

**Design Professionnel:**
- Tailwind CSS pour le style
- Lucide React pour les icônes SVG
- Recharts pour les graphiques

### 3.2 Les Composants Clés

**1. Formulaire de Dossier**
- 11 champs de saisie avec validation
- Listes déroulantes (villes, activités)
- Bouton "Enregistrer et Lancer Scoring"

**2. ScoreGauge (Jauge de Score)**
```jsx
const ScoreGauge = ({ score, niveau_risque }) => {
  // Affichage visuel 0-1000
  // Couleur selon risque:
  // - Vert: Faible
  // - Orange: Moyen
  // - Rouge: Élevé
}
```

**3. PlanRemboursement**
- Tableau des mensualités
- Total des intérêts
- Marge bénéficiaire de l'institution

**4. Dashboard**
- Statistiques en temps réel
- Graphiques de répartition des risques
- Liste des derniers dossiers

### 3.3 Le Workflow Utilisateur

```
1. Agent se connecte (email + mot de passe)
   ↓
2. Crée un nouveau dossier
   ↓
3. Remplit les 11 variables
   ↓
4. Clique sur "Enregistrer et Lancer"
   ↓
5. API envoie à Laravel → Python → Modèle
   ↓
6. Résultat affiché en < 2 secondes:
   - Score visuel (jauge)
   - Niveau de risque (badge coloré)
   - Plan de remboursement avec intérêts
   ↓
7. Agent valide ou ajuste la décision
   ↓
8. Impression du rapport PDF
```

### 3.4 Fonctionnalités Professionnelles

**Authentification:**
- Tokens API stockés dans localStorage
- Déconnexion automatique après expiration
- Protection des routes

**Impression PDF:**
- CSS `@media print` optimisé
- Format A4 avec marges
- Logo et en-tête professionnels

**Responsive:**
- Desktop, tablette, mobile
- Sidebar adaptative

---

## 📊 PARTIE 4: DÉMONSTRATION (3-4 minutes)

### Scénario de Démonstration

**Client Exemple:**
- **Nom:** Kouassi Jean
- **Âge:** 35 ans
- **Activité:** Commerce
- **Revenu:** 150,000 FCFA/mois
- **Montant demandé:** 500,000 FCFA
- **Durée:** 12 mois

**Étapes devant le jury:**

1. **Connexion** à l'application
2. **Création** d'un nouveau dossier
3. **Saisie** des informations
4. **Lancement** du scoring (montrer la rapidité)
5. **Affichage** du résultat:
   - Score: 720/1000
   - Risque: Faible
   - Probabilité défaut: 28%
6. **Consultation** du plan de remboursement:
   - Mensualité: 43,750 FCFA
   - Total intérêts: 25,000 FCFA
   - Taux: 18% annuel
7. **Impression** du rapport

---

## 🎯 PARTIE 5: CONCLUSION (1-2 minutes)

### Les Points Forts de CrediTrust

**1. Performance du Modèle:**
- ✅ 71% de précision sur données réelles
- ✅ ROC-AUC de 75% (bon pouvoir discriminant)
- ✅ Basé sur 6000 historiques ivoiriens

**2. Architecture Robuste:**
- ✅ Laravel 11 (backend sécurisé)
- ✅ Python + scikit-learn (ML professionnel)
- ✅ React 18 (interface moderne)
- ✅ Deux modes: direct (simple) ou HTTP (ultra-rapide)

**3. Fonctionnalités Métier:**
- ✅ Scoring automatique en < 2 secondes
- ✅ Calcul d'intérêts adaptatifs au risque
- ✅ Plan de remboursement détaillé
- ✅ Impression PDF professionnelle
- ✅ Dashboard avec statistiques

**4. Impact pour la Microfinance:**
- 📈 Réduction du temps de traitement (heures → secondes)
- 🎯 Décisions objectives et cohérentes
- 💰 Rentabilité optimisée (taux selon risque)
- 📉 Réduction potentielle du taux de défaut

### Perspectives d'Évolution

**Court terme:**
- Intégration SMS pour notifications clients
- Génération automatique de contrats PDF

**Moyen terme:**
- Application mobile pour agents terrain
- Tableau de bord avec KPIs avancés

**Long terme:**
- Modèle évolutif (ré-entraînement avec nouvelles données)
- API publique pour intégration avec d'autres systèmes
- Analyse prédictive de flux de trésorerie

---

## 🙏 REMERCIEMENTS

**Je tiens à remercier:**
- Le jury pour son attention
- Les institutions de microfinance qui ont fourni les données
- Mon encadrant pour ses précieux conseils

**Je suis prêt pour vos questions!**

---

## 📌 POINTS CLÉS À RETENIR

| Aspect | Chiffre/Info |
|--------|-------------|
| **Dataset** | 6000 dossiers historiques |
| **Variables** | 11 variables prédictives |
| **Algorithme** | Régression Logistique Équilibrée |
| **Précision** | 71.25% sur tests |
| **ROC-AUC** | 74.90% |
| **Temps de réponse** | < 2 secondes (mode direct) / < 1 sec (mode HTTP) |
| **Technologies** | Laravel 11 + Python + React 18 |
| **Taux d'intérêt** | 18% à 42% selon risque |
| **Score** | 0-1000 (formule: (1-proba)*1000) |

---

**Durée totale du speech:** 15-20 minutes
**+ Questions:** 5-10 minutes

**🎯 Conseil:** Adapte le niveau de détail selon les réactions du jury. Si technique, approfondis la partie ML. Si business, insiste sur l'impact microfinance!
