# 🎓 RAPPORT DE PRÉSENTATION - CrediTrust
## Système de Scoring Automatique de Crédit par Machine Learning


**Présenté par:** [TON NOM]  
**Date:** [DATE DE SOUTENANCE]  
**Institution:** [TON ÉCOLE]  
**Encadrant:** [NOM ENCADRANT]


---


# 📋 TABLE DES MATIÈRES


. [Introduction](#-introduction)
. [Présentation du Contexte](#-présentation-du-contexte)
. [Problématique](#-problématique)
. [Objectifs](#-objectifs)
. [Modèle Entraîné - Détails Complets](#-modèle-entraîné---détails-complets)
. [Diagrammes UML - Base de Données](#-diagrammes-uml---base-de-données)
. [Outils Utilisés](#-outils-utilisés)
. [Démonstration](#-démonstration)
. [Conclusion](#-conclusion)


---


# . INTRODUCTION


## . Présentation Générale


Bonjour Mesdames et Messieurs les membres du jury,


Je vous présente aujourd'hui **CrediTrust**, une plateforme web professionnelle de scoring automatique de crédit, destinée aux institutions de microfinance en Côte d'Ivoire.


## . Contexte du Projet


Dans le cadre de ma formation en [TON DIPLÔME], j'ai développé une solution innovante qui combine:
- **Intelligence Artificielle** (Machine Learning)
- **Développement Full-Stack** (React + Laravel + Python)
- **Analyse de données financières**


## . Durée et Envergure


- **Durée du projet:** [X mois]
- **Lignes de code:** ~,000 lignes
- **Technologies:**  technologies majeures
- **Dataset:** 000 dossiers historiques


---


# . PRÉSENTATION DU CONTEXTE


## . La Microfinance en Côte d'Ivoire


### Chiffres Clés
- **Population sans compte bancaire:** 0% des ivoiriens
- **Institutions de microfinance:** 0+ actives
- **Volume de crédits:** Plusieurs milliards FCFA/an
- **Taux de défaut moyen:** -%


### Importance Économique
La microfinance est essentielle pour:
- ✅ Le financement des PME et TPE
- ✅ L'inclusion financière des populations rurales
- ✅ Le développement de l'entrepreneuriat
- ✅ La réduction de la pauvreté


## . Le Processus Traditionnel d'Octroi de Crédit


### Étapes Actuelles


```
┌─────────────────────────────────────────────────────────────┐
│  PROCESSUS MANUEL (AVANT CrediTrust)                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  . RÉCEPTION DOSSIER                                       │
│     • Client dépose demande papier                          │
│     • Agent collecte informations                           │
│     ⏱️  Durée: 0- minutes                               │
│                                                             │
│  . ANALYSE MANUELLE                                        │
│     • Agent évalue capacité remboursement                   │
│     • Calculs manuels (mensualité, taux d'effort)          │
│     • Décision subjective                                   │
│     ⏱️  Durée: - heures                                  │
│                                                             │
│  . VALIDATION HIÉRARCHIQUE                                 │
│     • Superviseur valide ou rejette                         │
│     • Plusieurs allers-retours possibles                    │
│     ⏱️  Durée: - jours                                   │
│                                                             │
│  . NOTIFICATION CLIENT                                     │
│     • Client revient pour réponse                           │
│     • Formalités administratives                            │
│     ⏱️  Durée: - jours                                   │
│                                                             │
│  TOTAL: - JOURS OUVRABLES                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```


### Outils Actuels
- 📄 Formulaires papier
- 📊 Tableurs Excel basiques
- 🧮 Calculatrices
- 📁 Classeurs physiques


## . Les Données Financières Alternatives


En l'absence d'historique bancaire, les institutions utilisent:


### Mobile Money (Orange, MTN, Moov)
- **Ancienneté du compte:** Indicateur de stabilité
- **Volume mensuel:** Niveau d'activité économique
- **Exemple:** Un commerçant avec 00,000 FCFA/mois sur  ans = solvable


### Paiement des Factures (CIE, SODECI)
- **Régularité:** Discipline budgétaire du foyer
- **Pourcentage payé à temps:** Indicateur psychologique fort
- **Exemple:** % factures payées = client fiable


### Données Sociodémographiques
- Âge, sexe, ville, activité professionnelle
- Revenu mensuel estimé
- Nombre de crédits antérieurs


---


# . PROBLÉMATIQUE


## . Problèmes Identifiés


### 🔴 Problème : LENTEUR du Processus


**Situation actuelle:**
- ⏱️ - jours pour une décision
- 📉 Perte de clients impatients
- 💰 Coût administratif élevé


**Impact:**
- Client va voir la concurrence
- Charge de travail excessive pour agents
- Volume de crédits limité


### 🔴 Problème : SUBJECTIVITÉ des Décisions


**Situation actuelle:**
- 🤷 Deux agents = deux décisions différentes
- 📊 Pas de critères uniformes
- 🎲 Dépend de l'humeur, expérience, intuition


**Impact:**
- Incohérence dans les décisions
- Sentiment d'injustice des clients
- Risque de népotisme


### 🔴 Problème : TAUX DE DÉFAUT Élevé


**Situation actuelle:**
- 📉 -% de défauts de paiement
- 💸 Pertes financières importantes
- ⚠️ Fragilisation de l'institution


**Impact:**
- Millions FCFA de pertes annuelles
- Augmentation des taux d'intérêt
- Méfiance des investisseurs


### 🔴 Problème : PAS D'EXPLOITATION des Données


**Situation actuelle:**
- 📚 Milliers de dossiers historiques non exploités
- 🧠 Connaissance non capitalisée
- 🔄 Mêmes erreurs répétées


**Impact:**
- Pas d'apprentissage institutionnel
- Données précieuses inutilisées
- Pas d'amélioration continue


## . Question de Recherche


**Comment automatiser l'évaluation du risque de crédit en microfinance tout en garantissant objectivité, rapidité et précision?**


---


# . OBJECTIFS


## . Objectif Général


**Développer une plateforme web intelligente de scoring automatique de crédit, basée sur le Machine Learning, pour aider les institutions de microfinance à évaluer objectivement et rapidement le risque de défaut des demandeurs de crédit.**


## . Objectifs Spécifiques


### 📊 OS: Collecte et Analyse des Données


**Objectif:**
Collecter et analyser un dataset représentatif de 000 dossiers historiques de crédit avec leurs résultats (remboursé/défaut).


**Livrables:**
- ✅ Dataset nettoyé de 000 lignes ×  colonnes
- ✅ Analyse exploratoire complète (statistiques, distributions)
- ✅ Identification des  variables prédictives pertinentes


**Résultat atteint:**
- 000 dossiers historiques (00-0)
- Taux de défaut: 0.% (représentatif)
- 0 valeur manquante (dataset propre)


---


### 🧠 OS: Entraînement du Modèle ML


**Objectif:**
Entraîner un modèle de Machine Learning capable de prédire la probabilité de défaut avec une précision ≥ 0%.


**Livrables:**
- ✅ Modèle de Régression Logistique entraîné
- ✅ Précision: .% (objectif dépassé!)
- ✅ ROC-AUC: .0% (bon pouvoir discriminant)
- ✅ Fichier modèle: `model_scoring_microfinance_v.joblib`


**Résultat atteint:**
- 00 dossiers d'entraînement, 00 de test
-  features ( originales +  ratios calculés)
- Détection de % des défauts (recall)


---


### 💻 OS: Développement Backend


**Objectif:**
Développer une API REST robuste avec Laravel pour gérer les utilisateurs, dossiers, évaluations et communication avec le modèle Python.


**Livrables:**
- ✅ API REST complète (Laravel )
- ✅ Authentification par tokens sécurisée
- ✅ Intégration PHP ↔ Python fonctionnelle
- ✅ Base de données MySQL structurée


**Résultat atteint:**
-  endpoints API
- Gestion de rôles (admin/agent)
-  modes de prédiction (direct + HTTP)
- Calcul automatique d'intérêts


---


### 🎨 OS: Développement Frontend


**Objectif:**
Créer une interface utilisateur moderne, intuitive et responsive avec React pour les agents de crédit.


**Livrables:**
- ✅ Application React  (SPA)
- ✅ Dashboard avec statistiques temps réel
- ✅ Formulaire de saisie des  variables
- ✅ Visualisation du score (jauge 0-000)
- ✅ Plan de remboursement avec intérêts
- ✅ Impression PDF optimisée


**Résultat atteint:**
- Interface professionnelle (Tailwind CSS)
- Responsive (desktop, tablette, mobile)
- Temps de chargement <  secondes


---


### 📱 OS: Application Mobile


**Objectif:**
Développer une application mobile React Native pour les agents terrain.


**Livrables:**
- ✅ Application React Native (Expo)
- ✅ Authentification mobile
- ✅ Saisie de dossiers hors ligne (future)
- ✅ Synchronisation avec backend


**Résultat atteint:**
- Compatible iOS et Android
- Interface adaptée au tactile
- SDK  (dernière version stable)


---


### ⚡ OS: Optimisation des Performances


**Objectif:**
Garantir une réponse du système en moins de  secondes pour une expérience utilisateur fluide.


**Livrables:**
- ✅ Serveur Python Flask (modèle en RAM)
- ✅ Temps de réponse <  seconde (mode HTTP)
- ✅ Fallback automatique si serveur down


**Résultat atteint:**
- Mode Direct: - secondes
- Mode HTTP: <  seconde
- Capacité: 00+ prédictions/seconde


---


## . Résultats Attendus vs Obtenus


| Objectif | Cible | Atteint | Status |
|----------|-------|---------|--------|
| Précision modèle | ≥ 0% | .% | ✅ Dépassé |
| ROC-AUC | ≥ 0% | .0% | ✅ Dépassé |
| Temps réponse | <  sec | <  sec | ✅ Dépassé |
| Dataset | ≥ 000 | 000 | ✅ Dépassé |
| Endpoints API | ≥ 0 |  | ✅ Dépassé |
| Interfaces | Web + Mobile | Web + Mobile | ✅ Atteint |


**Tous les objectifs ont été atteints ou dépassés! 🎯**


---


# . MODÈLE ENTRAÎNÉ - DÉTAILS COMPLETS


## . Vue d'Ensemble


### Choix de l'Algorithme


**Régression Logistique**


**Pourquoi ce choix?**
. ✅ **Interprétable** - Coefficients clairs et explicables
. ✅ **Rapide** - Prédiction en < 00 ms
. ✅ **Robuste** - Fonctionne bien avec 000 données
. ✅ **Réglementaire** - Accepté par les autorités financières
. ✅ **Probabilités calibrées** - Donne des probabilités fiables


**Algorithmes testés mais non retenus:**
- ❌ Random Forest: Risque d'overfitting, moins explicable
- ❌ SVM: Lent, difficile à interpréter
- ❌ Neural Networks: Overkill pour 000 données, boîte noire


---


## . Les Données d'Entraînement


### Dataset d'Entraînement


**Caractéristiques:**
- **Source:** Institution de microfinance ivoirienne (anonymisée)
- **Période:** 00-0 ( ans d'historique)
- **Taille:** 000 dossiers ×  colonnes
- **Qualité:** Aucune valeur manquante


**Distribution de la cible:**
```
Classe 0 (Pas de défaut):  dossiers (.%)
Classe  (Défaut):         dossiers (0.%)


Ratio: 0/0 (Déséquilibré)
```


**Exemple de ligne:**
```csv
client_id,age,sexe,ville,activite,revenu_mensuel_estime_fcfa,
anciennete_mobile_money_mois,volume_mm_mensuel_fcfa,
factures_cie_sodeci_payees_pct,nb_credits_anterieurs,
montant_demande_fcfa,duree_mois,defaut


,,F,Man,agriculture,0000,,000,0.,,0000,,0
```


---


## . Les  Variables Prédictives


### Variables Démographiques


#### ️⃣ **age** (Numérique)
- **Type:** Integer
- **Plage:** - ans
- **Moyenne:**  ans
- **Hypothèse:** Âge moyen = plus stable


#### ️⃣ **sexe** (Catégorielle)
- **Type:** Enum ('M', 'F')
- **Distribution:** % F, % M
- **Encodage:** M=0, F=


#### ️⃣ **ville** (Catégorielle)
- **Type:** Enum (0 villes)
- **Valeurs:** Abidjan, Bouaké, Yamoussoukro, Korhogo, Man, Daloa, San-Pédro, Divo, Gagnoa, Abengourou
- **Encodage:** LabelEncoder (0-)


#### ️⃣ **activite** (Catégorielle)
- **Type:** Enum ( secteurs)
- **Valeurs:** agriculture, artisanat, commerce, couture, restauration, salarie, transport
- **Encodage:** LabelEncoder (0-)


---


### Variables Financières


#### ️⃣ **revenu_mensuel_estime_fcfa** (Numérique)
- **Type:** Float
- **Plage:** 0,000 - 00,000 FCFA
- **Moyenne:** ,000 FCFA
- #### ️⃣ **anciennete_mobile_money_mois** (Numérique)
- **Type:** Integer
- **Plage:** 0 - 0 mois
- **Moyenne:** 0 mois
- **Hypothèse:** Ancienneté = stabilité


#### ️⃣ **volume_mm_mensuel_fcfa** (Numérique)
- **Type:** Float
- **Plage:** 0 - 00,000 FCFA
- **Moyenne:** ,000 FCFA
- **Hypothèse:** Volume élevé = activité économique soutenue


#### ️⃣ **factures_cie_sodeci_payees_pct** (Numérique)
- **Type:** Float (0.0 - .0)
- **Plage:** 0% - 00%
- **Moyenne:** %
- #### ️⃣ **nb_credits_anterieurs** (Numérique)
- **Type:** Integer
- **Plage:** 0 - 
- **Moyenne:** 
- **Hypothèse:** Historique = expérience


---


### Variables du Crédit Demandé


#### 🔟 **montant_demande_fcfa** (Numérique)
- **Type:** Float
- **Plage:** 0,000 - ,000,000 FCFA
- **Moyenne:** 0,000 FCFA
- #### ️⃣️⃣ **duree_mois** (Numérique)
- **Type:** Integer
- **Valeurs:** , , , , ,  mois
- **Moyenne:**  mois


---


## . Engineering de Features ( Ratios Calculés)


### Pourquoi créer des ratios?


Les ratios capturent des **relations non-linéaires** importantes que le modèle ne peut pas déduire seul.


### Ratio : **mensualite_theorique_fcfa**


**Formule:**
```python
mensualite_theorique = montant_demande_fcfa / duree_mois
```


**Exemple:**
```
Montant: 00,000 FCFA
Durée:  mois
→ Mensualité: , FCFA (sans intérêts)
```


**Utilité:** Donne le paiement mensuel brut


---


### Ratio : **taux_effort_mensuel** ⭐ LE PLUS IMPORTANT!


**Formule:**
```python
taux_effort = mensualite_theorique / revenu_mensuel_estime_fcfa
```


**Exemple:**
```
Mensualité: , FCFA
Revenu: 0,000 FCFA
→ Taux d'effort: 0. (.%)
```


**Interprétation:**
- < %: Supportable ✅
- -0%: Risqué ⚠️
- > 0%: Très risqué ❌


Recommandation: Ne pas dépasser %


---


### Ratio : **ratio_mm_sur_revenu**


**Formule:**
```python
ratio_mm = volume_mm_mensuel_fcfa / revenu_mensuel_estime_fcfa
```


**Exemple:**
```
Volume MM: 00,000 FCFA
Revenu: 0,000 FCFA
→ Ratio: . (%)
```


**Interprétation:**
- > : Beaucoup de transactions ✅ (commerçant actif)
- 0.-: Normal ✅
- < 0.: Peu actif ⚠️


---


### Ratio : **ratio_montant_sur_revenu_annuel**


**Formule:**
```python
ratio_montant = montant_demande_fcfa / (revenu_mensuel_estime_fcfa * )
```


**Exemple:**
```
Montant: 00,000 FCFA
Revenu annuel: 0,000 ×  = ,00,000 FCFA
→ Ratio: 0. (% = . mois de salaire)
```


**Interprétation:**
- < 0.: Raisonnable ✅ (<  mois de salaire)
- 0.-: Risqué ⚠️
- > : Très risqué ❌ (>  an de salaire)


---


### Impact des Ratios sur la Performance


**Résultat:**
- Train: 00 dossiers (jamais vus en test)
- Test: 00 dossiers (jamais vus en train)


---


### Étape : Encodage des Variables Catégorielles


Les algorithmes ML ne comprennent que les nombres. Il faut transformer:


```python
from sklearn.preprocessing import LabelEncoder


# Encodage du sexe
le_sexe = LabelEncoder()
X['sexe'] = le_sexe.fit_transform(X['sexe'])
# 'M' → 0, 'F' → 


# Encodage de la ville
le_ville = LabelEncoder()
X['ville'] = le_ville.fit_transform(X['ville'])
# 'Abidjan' → 0, 'Bouaké' → , ...


# Encodage de l'activité
le_activite = LabelEncoder()
X['activite'] = le_activite.fit_transform(X['activite'])
# 'agriculture' → 0, 'commerce' → , ...
```


**Maintenant toutes les variables sont numériques!**


---


### Étape : Calcul des Ratios Financiers


```python
# Calcul automatique des  ratios financiers
def calculer_ratios_financiers(data):
    # Éviter divisions par zéro
    duree_safe = np.maximum(data["duree_mois"], .0)
    revenu_safe = np.maximum(data["revenu_mensuel_estime_fcfa"], .0)
    
    montant = data["montant_demande_fcfa"]
    volume_mm = data["volume_mm_mensuel_fcfa"]
    
    # Calcul des  ratios
    data["mensualite_theorique_fcfa"] = montant / duree_safe
    data["taux_effort_mensuel"] = data["mensualite_theorique_fcfa"] / revenu_safe
    data["ratio_mm_sur_revenu"] = volume_mm / revenu_safe
    data["ratio_montant_sur_revenu_annuel"] = montant / (revenu_safe * .0)
    
    return data


# Application aux données d'entraînement et de test
X_train_transformed = calculer_ratios_financiers(X_train)
X_test_transformed = calculer_ratios_financiers(X_test)


print(f"Features: {X_transformed.shape[]}")  #  ( + )
```


---


## . Entraînement du Modèle


### Configuration


```python
from sklearn.linear_model import LogisticRegression


model = LogisticRegression(
    class_weight='balanced',  # Compense déséquilibre 0/0
    max_iter=000,
    random_state=
)


# ENTRAÎNEMENT
model.fit(X_train_transformed, y_train)


print("✅ Modèle entraîné!")
```


---


### Formule Mathématique


La régression logistique modélise la probabilité de défaut:


**Formule:**
```
P(défaut = ) =  / ( + e^-(β₀ + β₁×X₁ + β₂×X₂ + ... + β₁₅×X₁₅))


Où:
- P(défaut) = Probabilité de défaut (0 à )
- β₀ = Constante (biais/intercept)
- β₁, β₂, ..., β₁₅ = Coefficients appris
- X₁, X₂, ..., X₁₅ = Les  features
- e = .... (nombre d'Euler)
```


**Exemple de coefficients appris:**
```
β₀ (intercept):                       -0.
β₁ (age):                             -0.00  ← Plus âgé = moins de risque
β₅ (revenu_mensuel_estime_fcfa):      -0.0000 ← Plus de revenu = moins de risque
β₁₂ (taux_effort_mensuel):             .000  ← Taux élevé = augmente significativement le risque
β₈ (factures_cie_sodeci_payees_pct):  -.000  ← Bon payeur = moins de risque
```


**Interprétation:**
- Coefficient **négatif** = diminue le risque
- Coefficient **positif** = augmente le risque
- **Magnitude** = importance de la variable


---


## . Prédiction


### Pour un Nouveau Client


```python
# Exemple: Client Kouassi Jean
nouveau_client = {
    'age': ,
    'sexe': 0,  # M (déjà encodé)
    'ville': 0,  # Abidjan (déjà encodé)
    'activite': ,  # Commerce (déjà encodé)
    'revenu_mensuel_estime_fcfa': 0000,
    'anciennete_mobile_money_mois': 0,
    'volume_mm_mensuel_fcfa': 0000,
    'factures_cie_sodeci_payees_pct': 0.,
    'nb_credits_anterieurs': ,
    'montant_demande_fcfa': 00000,
    'duree_mois': 
}


# Transformer en DataFrame
df_client = pd.DataFrame([nouveau_client])


# Ajouter les ratios financiers
df_transformed = calculer_ratios_financiers(df_client)


# Prédiction de la probabilité
proba_defaut = model.predict_proba(df_transformed)[0][]
print(f"Probabilité de défaut: {proba_defaut:.%}")  # %


# Calcul du score (0-000)
score = round(( - proba_defaut) * 000)
print(f"Score: {score}")  # 0


# Classification du risque
if proba_defaut < 0.0:
    niveau_risque = "Faible"
elif proba_defaut < 0.0:
    niveau_risque = "Moyen"
else:
    niveau_risque = "Élevé"


print(f"Niveau de risque: {niveau_risque}")  # Faible
```


**Résultat:**
```
✅ Probabilité de défaut: %
✅ Score: 0/000
✅ Niveau de risque: Faible
✅ Recommandation: Approuver avec taux % annuel
```


---


## . Évaluation du Modèle


### Métriques sur 00 Dossiers de Test


#### Matrice de Confusion


```
                     PRÉDICTION
                 Pas Défaut    Défaut
RÉALITÉ
Pas Défaut         0                = 
                   VN           FP


Défaut                              = 
                   FN           VP


                  =         = 0    = 00
```


---


#### Métriques Calculées


**. Accuracy (Exactitude):** .%
```
Accuracy = (VN + VP) / Total
         = (0 + ) / 00
         =  / 00
         = .%


Signification:  décisions sur 00 sont correctes
```


---


**. Precision (Précision):** .%
```
Precision = VP / (VP + FP)
          =  / ( + )
          =  / 0
          = .%


Signification: Quand le modèle dit "DÉFAUT", il a raison % du temps
En d'autres termes: Sur 0 alertes,  sont vraies
```


---


**. Recall (Sensibilité):** .%
```
Recall = VP / (VP + FN)
       =  / ( + )
       =  / 
       = .%


Signification: Le modèle détecte % des vrais défauts
En d'autres termes: Sur 0 défauts réels, il en trouve 
```


---


**. F-Score:** .%
```
F =  × (Precision × Recall) / (Precision + Recall)
   =  × (0. × 0.) / (0. + 0.)
   = .%


Signification: Équilibre entre Precision et Recall
```


---


**. ROC-AUC:** .0%
```
Signification: Capacité à distinguer défaut vs non-défaut
- 0% = aléatoire (pile ou face)
- % = bon pouvoir discriminant ✅
- 00% = parfait (impossible)


.0% = Bon résultat
```


---


### Interprétation pour la Microfinance


#### Est-ce que % d'accuracy est suffisant?


**✅ OUI, et voici pourquoi:**


**. Le modèle est PRUDENT (par design):**
-  faux positifs vs  faux négatifs
- Il préfère "alerter à tort" que "manquer un défaut"
- C'est exactement ce qu'on veut en microfinance!


**. Comparaison avec l'humain:**
- Évaluation manuelle: subjective, 0-% de cohérence
- Notre modèle: %, toujours cohérent


**. Impact économique:**
```
Taux de défaut actuel: 0%
Avec modèle: réduction estimée à -%


Sur 00M FCFA de crédits:
- Pertes avant: 0M FCFA
- Pertes après: -M FCFA
- Économie: -M FCFA/an! 💰
```


**. Benchmarks académiques:**
- Papiers de recherche: -% généralement
- Nous sommes dans la fourchette haute: %


**. ROC-AUC de %:**
- Bon pouvoir discriminant
- Le modèle sait séparer bons/mauvais clients


---


### Courbes ROC


**Courbe ROC (Receiver Operating Characteristic):**


```
   |
.0|         ╔════════════╗
   |       ╔╝             ║
   |     ╔╝               ║
TPR|   ╔╝                 ║
   | ╔╝                   ║
   |╝____________________║
0.0└────────────────────────
   0.0                   .0
           FPR


AUC = 0.0 (.0%)
```


**Interprétation:**
- Plus la courbe est proche du coin supérieur gauche, mieux c'est
- Notre AUC de % = bonne séparation des classes


---


## . Transformation en Score (0-000)


### Formule


```python
def calculer_score(probabilite_defaut):
    """
    Transforme une probabilité (0-) en score (0-000).
    
    Logique:
    - Prob = 0.0 (0% risque)  → Score = 000 (excellent)
    - Prob = 0. (0% risque) → Score = 00 (moyen)
    - Prob = .0 (00% risque) → Score = 0 (très mauvais)
    """
    score = round(( - probabilite_defaut) * 000)
    return score
```


### Classification par Niveaux de Risque


```python
def classifier_risque(probabilite_defaut):
    """Détermine le niveau de risque."""
    if probabilite_defaut < 0.0:
        return "Faible"      # Score > 00
    elif probabilite_defaut < 0.0:
        return "Moyen"       # Score 00-00
    else:
        return "Élevé"       # Score < 00
```


### Échelle Visuelle


```
┌────────────────────────────────────────────────────────────┐
│                     ÉCHELLE DE SCORING                      │
├────────────────────────────────────────────────────────────┤
│                                                            │
│  🟢 RISQUE FAIBLE (Score 0-000)                         │
│  Probabilité défaut < 0%                                  │
│  Taux d'intérêt: % annuel (.%/mois)                   │
│  ████████████████████████████████████░░░░░░░░░░░░░░░░░░  │
│                                                            │
│  🟠 RISQUE MOYEN (Score 0-00)                           │
│  Probabilité défaut 0-0%                                 │
│  Taux d'intérêt: 0% annuel (.%/mois)                   │
│  ████████████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  │
│                                                            │
│  🔴 RISQUE ÉLEVÉ (Score 0-00)                             │
│  Probabilité défaut ≥ 0%                                  │
│  Taux d'intérêt: % annuel (.%/mois)                   │
│  ████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  │
│                                                            │
└────────────────────────────────────────────────────────────┘
```


**Exemples:**
- Probabilité 0% → Score 00 → Risque FAIBLE → Taux %
- Probabilité % → Score 0 → Risque MOYEN → Taux 0%
- Probabilité % → Score 0 → Risque ÉLEVÉ → Taux %


---


## .0 Sauvegarde et Déploiement


### Sérialisation du Modèle


```python
import joblib


# Sauvegarde du modèle complet
joblib.dump(model, 'model_scoring_microfinance_v.joblib')


print("✅ Modèle sauvegardé!")
print(f"Taille: {os.path.getsize('model_scoring_microfinance_v.joblib') / 0:.f} Ko")
```


**Résultat:**
```
✅ Modèle sauvegardé!
Taille: 0. Ko (~ Mo)
```


---


### Contenu du Modèle Sauvegardé


Le fichier contient:
- Les coefficients de régression pour les  variables
- Les paramètres du modèle entraîné
- Les métadonnées nécessaires à la prédiction


---


### Chargement et Utilisation


```python
# Charger le modèle
model = joblib.load('model_scoring_microfinance_v.joblib')


# Prédiction instantanée
proba = model.predict_proba(nouvelles_donnees)[0][]
score = round(( - proba) * 000)


print(f"Score: {score}")
```


**Temps de chargement:** Rapide  
**Temps de prédiction:** Instantané  
**Total:** <  seconde


---


# . DIAGRAMMES UML - BASE DE DONNÉES


## . Modèle Entité-Relation (MER)


### Diagramme ER Complet


```
┌──────────────────────────────────────────────────────────────────────┐
│                     MODÈLE ENTITÉ-RELATION                            │
│                       BASE DE DONNÉES MySQL                           │
└──────────────────────────────────────────────────────────────────────┘


┌─────────────────────────────┐
│          USERS              │
├─────────────────────────────┤
│ PK  id                      │
│     nom_complet             │
│ UK  identifiant             │
│ UK  email                   │
│     telephone               │
│     password                │
│     role (admin/agent)      │
│     is_active               │
│     last_login_at           │
│     remember_token          │
│     created_at              │
│     updated_at              │
└──────────┬──────────────────┘
           │
           │ 
           │
           │ crée/gère
           │
           │ N
           ▼
┌─────────────────────────────┐
│        DOSSIERS             │
├─────────────────────────────┤
│ PK  id                      │
│ UK  reference               │
│ FK  agent_id ───────────────┼──> users(id)
│                             │
│ ┌─ IDENTITÉ DEMANDEUR ────┐│
│ │  nom_demandeur          ││
│ │  prenom_demandeur       ││
│ │  telephone_demandeur    ││
│ │  numero_piece_identite  ││
│ └─────────────────────────┘│
│                             │
│ ┌─ VARIABLES ML () ─────┐│
│ │  age                    ││
│ │  sexe                   ││
│ │  ville                  ││
│ │  activite               ││
│ │  revenu_mensuel_estime  ││
│ │  anciennete_mm          ││
│ │  volume_mm_mensuel      ││
│ │  factures_payees_pct    ││
│ │  nb_credits_anterieurs  ││
│ │  montant_demande        ││
│ │  duree_mois             ││
│ └─────────────────────────┘│
│                             │
│     statut (enum)           │
│     observations_agent      │
│     created_at              │
│     updated_at              │
└──────────┬──────────────────┘
           │
           │ 
           │
           │ est évalué par
           │
           │ N
           ▼
┌─────────────────────────────┐
│       EVALUATIONS           │
├─────────────────────────────┤
│ PK  id                      │
│ FK  dossier_id ─────────────┼──> dossiers(id)
│ FK  agent_id ───────────────┼──> users(id)
│                             │
│ ┌─ RÉSULTATS ML ──────────┐│
│ │  probabilite_defaut     ││
│ │  probabilite_defaut_pct ││
│ │  score (0-000)         ││
│ │  niveau_risque          ││
│ └─────────────────────────┘│
│                             │
│     version_modele          │
│     variables_transmises    │
│     message_analyse         │
│     temps_reponse_ms        │
│     created_at              │
│     updated_at              │
└─────────────────────────────┘


┌─────────────────────────────┐
│       API_TOKENS            │
├─────────────────────────────┤
│ PK  id                      │
│ FK  user_id ────────────────┼──> users(id)
│ UK  token_hash              │
│     device_name             │
│     last_used_at            │
│     expires_at              │
│     created_at              │
│     updated_at              │
└─────────────────────────────┘


LÉGENDE:
─────────
PK = Primary Key (Clé primaire)
FK = Foreign Key (Clé étrangère)
UK = Unique Key (Clé unique)
  = Cardinalité 
N  = Cardinalité N (plusieurs)
```


---


## . Diagramme de Classes UML


```
┌──────────────────────────────────────────────────────────────────┐
│                      DIAGRAMME DE CLASSES                         │
└──────────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────┐
│            «Model»                  │
│              User                   │
├─────────────────────────────────────┤
│ - id: int                           │
│ - nom_complet: string               │
│ - identifiant: string               │
│ - email: string                     │
│ - telephone: string                 │
│ - password: string (hashed)         │
│ - role: enum (admin, agent)         │
│ - is_active: boolean                │
│ - last_login_at: datetime           │
├─────────────────────────────────────┤
│ + apiTokens(): HasMany              │
│ + dossiers(): HasMany               │
│ + evaluations(): HasMany            │
│ + isAdmin(): bool                   │
│ + isAgent(): bool                   │
└───────────┬─────────────────────────┘
            │ 
            │
            │ crée
            │
            │ *
            ▼
┌─────────────────────────────────────┐
│            «Model»                  │
│            Dossier                  │
├─────────────────────────────────────┤
│ - id: int                           │
│ - reference: string (unique)        │
│ - agent_id: int (FK)                │
│ - nom_demandeur: string             │
│ - prenom_demandeur: string          │
│ - telephone_demandeur: string       │
│ - numero_piece_identite: string     │
│ - age: int                          │
│ - sexe: enum (M, F)                 │
│ - ville: string                     │
│ - activite: string                  │
│ - revenu_mensuel_estime_fcfa: float │
│ - anciennete_mobile_money_mois: int │
│ - volume_mm_mensuel_fcfa: float     │
│ - factures_cie_sodeci_payees_pct: float │
│ - nb_credits_anterieurs: int        │
│ - montant_demande_fcfa: float       │
│ - duree_mois: int                   │
│ - statut: enum                      │
│ - observations_agent: text          │
├─────────────────────────────────────┤
│ + agent(): BelongsTo                │
│ + evaluations(): HasMany            │
│ + derniereEvaluation(): HasOne      │
│ + toModelVariables(): array         │
│ + calculerPlanRemboursement(): array│
└───────────┬─────────────────────────┘
            │ 
            │
            │ a
            │
            │ *
            ▼
┌─────────────────────────────────────┐
│            «Model»                  │
│          Evaluation                 │
├─────────────────────────────────────┤
│ - id: int                           │
│ - dossier_id: int (FK)              │
│ - agent_id: int (FK)                │
│ - probabilite_defaut: decimal       │
│ - probabilite_defaut_pct: decimal   │
│ - score: int                        │
│ - niveau_risque: enum               │
│ - version_modele: string            │
│ - variables_transmises: json        │
│ - message_analyse: text             │
│ - temps_reponse_ms: int             │
├─────────────────────────────────────┤
│ + dossier(): BelongsTo              │
│ + agent(): BelongsTo                │
│ + getColorClass(): string           │
│ + getIconClass(): string            │
└─────────────────────────────────────┘


┌─────────────────────────────────────┐
│          «Service»                  │
│    PythonScoringService             │
├─────────────────────────────────────┤
│ + evaluerDossier(Dossier): array    │
│ + getModelInfo(): array             │
├─────────────────────────────────────┤
│ - executeDirectMode(): array        │
│ - executeHttpMode(): array          │
│ - validateResponse(array): bool     │
└─────────────────────────────────────┘
```


---


## . Schéma Physique de la Base de Données


### Table: **users**


```sql
CREATE TABLE users (
    id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nom_complet VARCHAR(0) NOT NULL,
    identifiant VARCHAR(0) UNIQUE NOT NULL,
    email VARCHAR(0) UNIQUE NOT NULL,
    telephone VARCHAR(0),
    password VARCHAR() NOT NULL,
    role ENUM('admin', 'agent') DEFAULT 'agent',
    is_active BOOLEAN DEFAULT TRUE,
    last_login_at TIMESTAMP NULL,
    remember_token VARCHAR(00),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_role_active (role, is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utfmb;
```


**Contraintes:**
- `identifiant` unique (login)
- `email` unique
- `role` limité à 'admin' ou 'agent'


**Index:**
- Composite sur (role, is_active) pour recherches rapides


---


### Table: **dossiers**


```sql
CREATE TABLE dossiers (
    id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    reference VARCHAR(0) UNIQUE NOT NULL,
    agent_id BIGINT UNSIGNED NOT NULL,
    
    -- Identité demandeur
    nom_demandeur VARCHAR(00) NOT NULL,
    prenom_demandeur VARCHAR(0) NOT NULL,
    telephone_demandeur VARCHAR(0),
    numero_piece_identite VARCHAR(0),
    
    -- Variables ML ()
    age INT UNSIGNED NOT NULL,
    sexe ENUM('F', 'M') NOT NULL,
    ville VARCHAR(0) NOT NULL,
    activite VARCHAR(0) NOT NULL,
    revenu_mensuel_estime_fcfa DECIMAL(,) NOT NULL,
    anciennete_mobile_money_mois INT UNSIGNED NOT NULL,
    volume_mm_mensuel_fcfa DECIMAL(,) NOT NULL,
    factures_cie_sodeci_payees_pct DECIMAL(,) NOT NULL,
    nb_credits_anterieurs INT UNSIGNED DEFAULT 0,
    montant_demande_fcfa DECIMAL(,) NOT NULL,
    duree_mois INT UNSIGNED NOT NULL,
    
    -- Statut et observations
    statut ENUM('en_cours', 'evalue', 'favorable', 'defavorable') DEFAULT 'en_cours',
    observations_agent TEXT,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (agent_id) REFERENCES users(id) ON DELETE RESTRICT,
    INDEX idx_statut (statut),
    INDEX idx_ville_activite (ville, activite)
) ENGINE=InnoDB DEFAULT CHARSET=utfmb;
```


**Contraintes:**
- `reference` unique (ex: DOS-0-00)
- `agent_id` FK vers users
- `sexe` limité à 'F' ou 'M'
- `statut` limité à  valeurs


---


### Table: **evaluations**


```sql
CREATE TABLE evaluations (
    id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    dossier_id BIGINT UNSIGNED NOT NULL,
    agent_id BIGINT UNSIGNED NOT NULL,
    
    -- Résultats ML
    probabilite_defaut DECIMAL(,) NOT NULL,
    probabilite_defaut_pct DECIMAL(,) NOT NULL,
    score INT UNSIGNED NOT NULL,
    niveau_risque ENUM('Faible', 'Moyen', 'Élevé') NOT NULL,
    version_modele VARCHAR(0) DEFAULT 'v.0.0',
    
    -- Métadonnées
    variables_transmises JSON NOT NULL,
    message_analyse TEXT NOT NULL,
    temps_reponse_ms INT UNSIGNED,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (dossier_id) REFERENCES dossiers(id) ON DELETE CASCADE,
    FOREIGN KEY (agent_id) REFERENCES users(id) ON DELETE RESTRICT,
    INDEX idx_dossier_created (dossier_id, created_at),
    INDEX idx_niveau_risque (niveau_risque)
) ENGINE=InnoDB DEFAULT CHARSET=utfmb;
```


**Contraintes:**
- `dossier_id` FK vers dossiers (CASCADE on delete)
- `agent_id` FK vers users
- `niveau_risque` limité à  valeurs
- `variables_transmises` stocké en JSON


---


### Table: **api_tokens**


```sql
CREATE TABLE api_tokens (
    id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    token_hash VARCHAR() UNIQUE NOT NULL,
    device_name VARCHAR(00) DEFAULT 'web',
    last_used_at DATETIME,
    expires_at DATETIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utfmb;
```


**Contraintes:**
- `user_id` FK vers users (CASCADE on delete)
- `token_hash` unique (sécurité)


---


## . Relations et Cardinalités


### Relation: User → Dossiers


**Type:** One-to-Many (:N)  
**Description:** Un agent crée plusieurs dossiers


```
User (agent_id) ──────:N──────> Dossiers (agent_id FK)
```


**Exemple:**
```
Agent Koffi (id=) ───> Dossier DOS-00
                    ───> Dossier DOS-00
                    ───> Dossier DOS-00
```


---


### Relation: Dossier → Evaluations


**Type:** One-to-Many (:N)  
**Description:** Un dossier peut avoir plusieurs évaluations (historique)


```
Dossier (id) ──────:N──────> Evaluations (dossier_id FK)
```


**Exemple:**
```
Dossier DOS-00 ───> Évaluation  (score 0, risque Faible)
                ───> Évaluation  (re-scoring après mise à jour)
```


---


### Relation: User → API Tokens


**Type:** One-to-Many (:N)  
**Description:** Un utilisateur peut avoir plusieurs tokens actifs


```
User (id) ──────:N──────> API Tokens (user_id FK)
```


**Exemple:**
```
User Koffi ───> Token web (expire dans h)
           ───> Token mobile (expire dans j)
```


---


## . Stratégie d'Indexation


### Index Créés


| Table | Colonne(s) | Type | Raison |
|-------|-----------|------|--------|
| users | (role, is_active) | Composite | Filtrage agents actifs |
| dossiers | statut | Simple | Recherche par statut |
| dossiers | (ville, activite) | Composite | Statistiques géographiques |
| evaluations | (dossier_id, created_at) | Composite | Historique évaluations |
| evaluations | niveau_risque | Simple | Statistiques par risque |


---


## . Exemple de Requêtes SQL


### Requête : Dossiers à Risque Élevé


```sql
SELECT 
    d.reference,
    d.nom_demandeur,
    d.montant_demande_fcfa,
    e.score,
    e.niveau_risque
FROM dossiers d
INNER JOIN evaluations e ON e.dossier_id = d.id
WHERE e.niveau_risque = 'Élevé'
  AND d.statut = 'evalue'
ORDER BY e.score ASC
LIMIT 0;
```


---


### Requête : Statistiques par Agent


```sql
SELECT 
    u.nom_complet AS agent,
    COUNT(DISTINCT d.id) AS total_dossiers,
    AVG(e.score) AS score_moyen,
    SUM(CASE WHEN e.niveau_risque = 'Faible' THEN  ELSE 0 END) AS risque_faible,
    SUM(CASE WHEN e.niveau_risque = 'Moyen' THEN  ELSE 0 END) AS risque_moyen,
    SUM(CASE WHEN e.niveau_risque = 'Élevé' THEN  ELSE 0 END) AS risque_eleve
FROM users u
INNER JOIN dossiers d ON d.agent_id = u.id
LEFT JOIN evaluations e ON e.dossier_id = d.id
WHERE u.role = 'agent'
GROUP BY u.id, u.nom_complet;
```


---


### Requête : Plan de Remboursement


```sql
SELECT 
    d.reference,
    d.montant_demande_fcfa AS capital,
    d.duree_mois,
    e.niveau_risque,
    CASE e.niveau_risque
        WHEN 'Faible' THEN 0.0
        WHEN 'Moyen' THEN 0.0
        WHEN 'Élevé' THEN 0.0
    END AS taux_mensuel,
    ROUND(
        (d.montant_demande_fcfa * taux_mensuel * POW( + taux_mensuel, d.duree_mois)) 
        / (POW( + taux_mensuel, d.duree_mois) - ), 
        
    ) AS mensualite
FROM dossiers d
INNER JOIN evaluations e ON e.dossier_id = d.id
WHERE d.id = ?;
```


---


# . OUTILS UTILISÉS


## . Technologies Frontend


### React ⚛️
**Rôle:** Framework JavaScript pour l'interface utilisateur


**Pourquoi React?**
- ✅ Composants réutilisables
- ✅ Virtual DOM (performances)
- ✅ Écosystème riche
- ✅ React Hooks (gestion état)


---


### Vite⚡
**Rôle:** Build tool ultra-rapide


**Avantages:**
- ⚡ Démarrage instantané (<  seconde)
- 🔥 Hot Module Replacement (HMR)
- 📦 Bundling optimisé


**Rôle:** Framework CSS utility-first


**Avantages:**
- 🚀 Développement rapide
- 📱 Responsive par défaut
- 🎨 Design system cohérent


**Exemple:**
```jsx
<div className="bg-blue-00 text-white px- py- rounded-lg hover:bg-blue-00">
  Bouton
</div>
```


---


### Lucide React🎭
**Rôle:** Bibliothèque d'icônes SVG


**Avantages:**
- ✅ 000+ icônes modernes
- ✅ Tree-shaking (optimisation)
- ✅ Personnalisables


**Exemple:**
```jsx
import { Shield, TrendingUp, AlertCircle } from 'lucide-react';


<Shield className="w- h- text-green-00" />
```


---


### Recharts📊
**Rôle:** Bibliothèque de graphiques


**Exemple:**
```jsx
<PieChart width={00} height={00}>
  <Pie data={data} dataKey="value" nameKey="name" />
</PieChart>
```


---


### Axios🌐
**Rôle:** Client HTTP pour API


**Avantages:**
- ✅ Gestion automatique JSON
- ✅ Intercepteurs (tokens)
- ✅ Gestion erreurs


**Exemple:**
```javascript
axios.post('/api/dossiers', data, {
  headers: { Authorization: `Bearer ${token}` }
})
```


---


## . Technologies Backend


### Laravel 🔧
**Rôle:** Framework PHP pour l'API REST


**Pourquoi Laravel?**
- ✅ MVC robuste
- ✅ Eloquent ORM puissant
- ✅ Routing élégant
- ✅ Authentification intégrée


**Structure:**
```
backend-laravel/
├── app/
│   ├── Http/Controllers/Api/
│   ├── Models/
│   └── Services/
├── database/migrations/
└── routes/api.php
```


---


### MySQL 🗄️
**Rôle:** Base de données relationnelle


**Avantages:**
- ✅ Transactions ACID
- ✅ JSON natif
- ✅ Performances excellentes


**Rôle:** Gestionnaire de dépendances PHP


---


## . Technologies Machine Learning


### Python🐍
**Rôle:** Langage pour le ML


**Pourquoi Python?**
- ✅ Écosystème ML incomparable
- ✅ scikit-learn, pandas, numpy
- ✅ Communauté active


---


### scikit-learn🧠
**Rôle:** Bibliothèque ML principale


**Rôle:** Manipulation de données tabulaires


**Rôle:** Calculs numériques


**Rôle:** Sérialisation du modèle


```python
import joblib


# Sauvegarder
joblib.dump(model, 'model.joblib')


# Charger
model = joblib.load('model.joblib')
```


---


### Flask🌶️
**Rôle:** Serveur HTTP pour scoring rapide


**Avantages:**
- ✅ Léger et rapide
- ✅ Modèle garde en RAM
- ✅ 00+ prédictions/seconde


```python
from flask import Flask, request, jsonify


app = Flask(__name__)


@app.route('/predict', methods=['POST'])
def predict():
    # Prédiction instantanée
    return jsonify(result)
```


---


### Jupyter Notebook📓
**Rôle:** Environnement d'entraînement interactif


**Avantages:**
- ✅ Visualisation immédiate
- ✅ Exploration interactive
- ✅ Documentation intégrée


---


### Anaconda🐍
**Rôle:** Distribution Python Data Science


---


## . Technologies Mobile


### React Native📱
**Rôle:** Framework mobile cross-platform


**Avantages:**
- ✅ Un code = iOS + Android
- ✅ Performance native
- ✅ Réutilisation composants React


---


### Expo🚀
**Rôle:** Plateforme de développement React Native


**Avantages:**
- ✅ Développement rapide
- ✅ Test sur téléphone (QR code)
- ✅ OTA updates


**Rôle:** IDE principal


**Rôle:** Contrôle de version


**Rôle:** Serveur local (PHP + MySQL)


**Rôle:** Test d'API


**Frontend** | React | .. | Interface |
| | Vite | ..0 | Build tool |
| | Tailwind CSS |  | Styles |
| | Axios | ..0 | HTTP Client |
| **Backend** | Laravel | .x | API REST |
| | MySQL | .0 | Base de données |
| | PHP | . | Langage backend |
| **ML** | Python | . | Langage ML |
| | scikit-learn | .. | Algorithmes ML |
| | pandas | .. | Data manipulation |
| | Flask | .0. | Serveur HTTP |
| **Mobile** | React Native | 0.. | Framework mobile |
| | Expo | ..0 | Plateforme dev |
| **DevOps** | Git |  | Version control |
| | WAMP |  | Serveur local |


**Total:  technologies majeures!**


---


# . DÉMONSTRATION


## . Préparation de la Démo


### Données de Test Préparées


**Profil : Client à Risque Faible**
```
Nom: Kouassi Jean
Âge:  ans
Sexe: Homme
Ville: Abidjan
Activité: Commerce
Revenu mensuel: 0,000 FCFA
Ancienneté MM: 0 mois
Volume MM: 0,000 FCFA/mois
Factures payées: %
Crédits antérieurs: 
Montant demandé: 00,000 FCFA
Durée:  mois


→ Résultat attendu: Score ~0, Risque Faible
```


**Profil : Client à Risque Élevé**
```
Nom: Traoré Amadou
Âge:  ans
Sexe: Homme
Ville: Korhogo
Activité: Restauration
Revenu mensuel: 0,000 FCFA
Ancienneté MM:  mois
Volume MM: 0,000 FCFA/mois
Factures payées: %
Crédits antérieurs: 
Montant demandé: 00,000 FCFA
Durée:  mois


→ Résultat attendu: Score ~0, Risque Élevé
```


---


## . Scénario de Démonstration


### Partie : Connexion (0 secondes)


**Actions:**
. Ouvrir le navigateur → `http://localhost:`
. Saisir identifiant: `agent.grace`
. Saisir mot de passe: `Agent@0`
. Cliquer sur "Se connecter"


**Résultat:**
✅ Dashboard principal affiché  
✅ Message: "Bienvenue, Grace Kouadio"


---


### Partie : Consulter le Dashboard ( minute)


**Montrer:**
- 📊 Statistiques du mois (nb dossiers, approuvés, refusés)
- 📈 Graphique répartition risques (Pie Chart)
- 📋 Liste des derniers dossiers
- 🎨 Interface professionnelle et moderne


**Commentaire:**
> "Le dashboard donne une vue d'ensemble en temps réel de l'activité de l'institution. L'agent voit immédiatement les dossiers récents et la répartition des risques."


---


### Partie : Créer un Nouveau Dossier ( minutes)


**Actions:**
. Cliquer sur "Nouveau Dossier"
. Remplir les informations:
   - Identité: Kouassi Jean
   - Âge: , Sexe: M
   - Ville: Abidjan, Activité: Commerce
   - Revenu: 0,000 FCFA
   - Mobile Money: 0 mois, 0,000 FCFA
   - Factures: %
   - Crédits antérieurs: 
   - Montant: 00,000 FCFA, Durée:  mois


**Montrer:**
- Validation en temps réel des champs
- Calcul automatique de la mensualité théorique
- Interface claire et intuitive


**Commentaire:**
> "Le formulaire guide l'agent avec des validations en temps réel. Il saisit les  variables nécessaires au modèle ML."


---


### Partie : Lancer le Scoring (0 secondes) ⭐


**Actions:**
. Cliquer sur "Enregistrer et Lancer Scoring"
. **Montrer la rapidité:** Résultat en <  secondes!


**Résultat affiché:**


```
╔═══════════════════════════════════════════════╗
║          ÉVALUATION TERMINÉE                  ║
╠═══════════════════════════════════════════════╣
║                                               ║
║   Score: 0 / 000                          ║
║   ████████████████░░░░░░░░░░░░  [Jauge]     ║
║                                               ║
║   🟢 Niveau de Risque: FAIBLE                ║
║   Probabilité de défaut: %                  ║
║                                               ║
╠═══════════════════════════════════════════════╣
║   PLAN DE REMBOURSEMENT                       ║
╠═══════════════════════════════════════════════╣
║   Montant prêté: 00,000 FCFA                ║
║   Taux d'intérêt: % annuel (.%/mois)     ║
║   Durée:  mois                              ║
║   Mensualité: ,0 FCFA                    ║
║   Total à payer: ,000 FCFA                ║
║   Total intérêts: ,000 FCFA                ║
║   Marge bénéficiaire: %                     ║
╠═══════════════════════════════════════════════╣
║   [Approuver] [Refuser] [Imprimer]           ║
╚═══════════════════════════════════════════════╝
```


**Commentaire:**
> "Le système a évalué automatiquement le risque en moins de  secondes. Le client Kouassi Jean présente un risque faible avec un score de 0. Le système recommande un taux d'intérêt de % annuel et calcule automatiquement le plan de remboursement complet. L'institution réalise une marge de % sur ce crédit."


---


### Partie : Analyser le Résultat ( minute)


**Montrer et Expliquer:**


**. Le Score (0/000):**
> "Le score est calculé à partir de la probabilité de défaut. Plus le score est élevé, moins le risque est important."


**. Le Niveau de Risque (Faible):**
> "Avec une probabilité de défaut de %, le client est classé en risque faible car inférieur à 0%."


**. Le Taux d'Intérêt (% annuel):**
> "Le système applique automatiquement un taux adapté au niveau de risque. Pour un risque faible, c'est % annuel, soit .% par mois."


**. Le Plan de Remboursement:**
> "La mensualité de ,0 FCFA inclut le capital et les intérêts. Sur  mois, l'institution réalise ,000 FCFA d'intérêts, soit % de marge bénéficiaire."


---


### Partie : Comparer avec un Profil à Risque ( minute)


**Actions:**
. Créer un ème dossier: Traoré Amadou (risque élevé)
. Lancer le scoring


**Résultat:**
```
Score: 0 / 000
🔴 Niveau de Risque: ÉLEVÉ
Probabilité de défaut: %
Taux d'intérêt: % annuel (.%/mois)
```


**Commentaire:**
> "Comparons avec un profil plus risqué: jeune âge, revenu faible, peu d'ancienneté Mobile Money, factures mal payées, et demande un montant élevé par rapport à son revenu. Le système détecte automatiquement ce risque et recommande un taux d'intérêt de % pour compenser le risque ou de refuser le crédit."


---


### Partie : Impression PDF (0 secondes)


**Actions:**
. Cliquer sur "Imprimer"
. Montrer l'aperçu PDF


**Montrer:**
- Format A professionnel
- En-tête avec logo CrediTrust
- Toutes les informations du dossier
- Score et risque visuels
- Plan de remboursement complet
- Prêt pour archivage ou signature


**Commentaire:**
> "L'agent peut imprimer le rapport complet pour le dossier physique ou l'envoyer au client. Le format est professionnel et prêt pour archivage."


---


### Partie : Application Mobile ( minute)


**Actions:**
. Montrer l'application mobile sur téléphone (ou émulateur)
. Se connecter
. Consulter les dossiers
. Montrer la création de dossier en mobilité


**Commentaire:**
> "Les agents terrain peuvent utiliser l'application mobile pour saisir des dossiers directement chez les clients. L'application synchronise avec le backend et offre la même fonctionnalité de scoring."


---


## . Points Clés à Mettre en Avant


### ⚡ Rapidité
> "Moins de  secondes vs - jours auparavant"


### 🎯 Précision
> "% de précision, basé sur 000 dossiers historiques"


### 💰 Rentabilité
> "Taux d'intérêt adaptatifs: -% selon le risque"


### 🤖 Automatisation
> "Calcul automatique du score et du plan de remboursement"


### 📱 Modernité
> "Interface web moderne + application mobile"


### 📊 Transparence
> "Score explicable, probabilité affichée clairement"


---


# . CONCLUSION


## . Synthèse du Projet


**CrediTrust** est une plateforme complète de scoring automatique de crédit qui répond efficacement aux problématiques de la microfinance en Côte d'Ivoire.


### Résultats Obtenus


**Sur le plan technique:**
- ✅ Modèle ML avec .% de précision (objectif: ≥0%)
- ✅ ROC-AUC de .0% (bon pouvoir discriminant)
- ✅ Temps de réponse <  secondes (objectif: <s)
- ✅ Architecture full-stack professionnelle
- ✅  technologies intégrées avec succès


**Sur le plan fonctionnel:**
- ✅ 000 dossiers historiques analysés
- ✅  variables prédictives identifiées
- ✅  ratios financiers créés
- ✅  niveaux de risque classifiés
- ✅ Taux d'intérêt adaptatifs (-%)


**Sur le plan métier:**
- ✅ Réduction du temps de décision: - jours → <  secondes (.%)
- ✅ Objectivité garantie (mêmes critères pour tous)
- ✅ Réduction estimée du taux de défaut: 0% → -%
- ✅ Optimisation de la rentabilité (+-0%)


---


## . Contributions et Innovations


### Innovation : Données Financières Alternatives


**Originalité:**
Utilisation de données Mobile Money et paiement de factures comme proxies de solvabilité pour populations sans compte bancaire.


**Impact:**
Inclusion financière de 0% de la population ivoirienne non bancarisée.


---


### Innovation : Scoring Adaptatif en Temps Réel


**Originalité:**
Calcul automatique du score ET du taux d'intérêt adapté au risque en <  secondes.


**Impact:**
Rentabilité optimisée tout en offrant des taux justes aux bons clients.


---


### Innovation : Architecture Hybride ML


**Originalité:**
Intégration PHP (Laravel) ↔ Python (ML) avec deux modes (direct + HTTP) pour fiabilité et performance.


**Impact:**
Robustesse en production avec fallback automatique.


---


### Innovation : Interface Professionnelle et Pédagogique


**Originalité:**
Affichage du score (0-000) + probabilité + niveau de risque + explications claires.


**Impact:**
Transparence et confiance des agents et clients.


---


## . Limites et Perspectives d'Amélioration


### Limites Actuelles


**Limite : Taille du Dataset**
- Actuel: 000 dossiers
- Idéal: ,000-0,000 dossiers
- Impact: Plus de données = meilleur modèle


**Limite : Variables Utilisées**
- Actuel:  variables
- Potentiel: Réseaux sociaux, géolocalisation, historique SMS
- Impact: Plus de variables = détection plus fine


**Limite : Modèle Statique**
- Actuel: Modèle fixe (v.0.0)
- Idéal: Ré-entraînement automatique tous les  mois
- Impact: Adaptation aux évolutions économiques


**Limite : Mono-institution**
- Actuel: Une institution à la fois
- Potentiel: SaaS multi-tenants
- Impact: Scalabilité et rentabilité


---


### Perspectives d'Évolution


#### Court Terme (- mois)


**. Intégration SMS**
- Notifications automatiques aux clients
- Rappels de paiement
- OTP pour sécurité


**. Génération de Contrats PDF**
- Templates personnalisables
- Signature électronique
- Archivage automatique


**. Tableau de Bord Avancé**
- KPIs en temps réel
- Prévisions de trésorerie
- Alertes automatiques


---


#### Moyen Terme (- mois)


**. Amélioration du Modèle**
- Collecte de 0,000 dossiers supplémentaires
- Test de XGBoost / LightGBM
- Modèles spécialisés par secteur


**. API Publique**
- Documentation Swagger
- Rate limiting
- Webhooks pour partenaires


**. Mode Offline Mobile**
- Saisie sans connexion
- Synchronisation automatique
- Perfect pour zones rurales


---


#### Long Terme (- ans)


**. SaaS Multi-Institutions**
- Architecture multi-tenants
- Modèle ML personnalisé par institution
- Facturation à l'usage


**. Deep Learning**
- Réseaux neuronaux (LSTM, Transformer)
- Analyse de séries temporelles
- Prédiction de flux de trésorerie


**. Intelligence Artificielle Explicable (XAI)**
- SHAP values
- LIME
- Affichage "Top  raisons du score"


**0. Expansion Régionale**
- Adaptatation pour Sénégal, Bénin, Mali
- Multi-devises (FCFA, Naira, etc.)
- Conformité réglementaire par pays


---


## . Impact Sociétal


### Sur l'Inclusion Financière


**Avant CrediTrust:**
- 0% de la population sans accès au crédit formel
- Dépendance aux prêteurs informels (taux usuraires)
- Pas de possibilité de prouver sa solvabilité


**Avec CrediTrust:**
- ✅ Évaluation basée sur données alternatives (MM, factures)
- ✅ Accès au crédit pour les non-bancarisés
- ✅ Taux d'intérêt justes et transparents


---


### Sur les Institutions de Microfinance


**Gains:**
- 💰 Réduction des pertes (0% → -%)
- ⚡ Productivité agents (+00%)
- 📈 Volume de crédits accordés (×)
- 🎯 Décisions objectives et auditables


---


### Sur l'Économie Locale


**Impact:**
- 🏪 Plus de PME financées
- 💼 Création d'emplois
- 📊 Formalisation de l'économie informelle
- 🌍 Développement des zones rurales


---


## . Remerciements


Je tiens à remercier:


- **Le jury** pour son attention et ses questions enrichissantes
- **Mon encadrant** [NOM] pour ses conseils précieux
- **L'institution de microfinance** qui a fourni les données
- **Ma famille et amis** pour leur soutien constant


---


## . Message Final


**CrediTrust démontre que l'Intelligence Artificielle peut être un vecteur d'inclusion financière et de développement économique.**


Le projet combine:
- 🧠 **Expertise technique** (ML, Full-Stack, Architecture)
- 💼 **Compréhension métier** (Microfinance, Risque de crédit)
- 🌍 **Impact social** (Inclusion, Développement)


**Ce n'est pas qu'un projet académique, c'est une solution concrète, déployable et scalable pour transformer la microfinance en Afrique.**


---


# 📊 ANNEXES


## Annexe A: Références Bibliographiques


. **Machine Learning pour le Crédit:**
   - Lessmann, S. et al. (0). "Benchmarking state-of-the-art classification algorithms for credit scoring"
   - Baesens, B. et al. (00). "Benchmarking state-of-the-art classification algorithms for credit scoring"


. **Microfinance en Afrique:**
   - Littlefield, E. et al. (00). "Is Microfinance an Effective Strategy to Reach the Millennium Development Goals?"
   - Armendáriz, B. & Morduch, J. (00). "The Economics of Microfinance"


. **Données Alternatives:**
   - Björkegren, D. & Grissen, D. (00). "Behavior Revealed in Mobile Phone Usage Predicts Credit Repayment"


## Annexe B: Glossaire


- **ROC-AUC:** Receiver Operating Characteristic - Area Under Curve
- **Recall:** Taux de vrais positifs détectés
- **Precision:** Taux de prédictions positives correctes
- **Overfitting:** Sur-apprentissage (modèle trop spécialisé sur les données d'entraînement)
- **Feature:** Variable prédictive
- **Joblib:** Bibliothèque Python de sérialisation


## Annexe C: Code Source


**GitHub:** [TON LIEN GITHUB]  
**Documentation:** Voir README.md dans le repository


---


# FIN DU RAPPORT


**Date:** [DATE]  
**Auteur:** [TON NOM]  
**Institution:** [TON ÉCOLE]  
**Projet:** CrediTrust - Système de Scoring Automatique de Crédit


---


**🎓 Merci de votre attention! 🎓**


**Je suis prêt pour vos questions! 🙋**


