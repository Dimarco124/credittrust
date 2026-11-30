# 📊 CODE PlantUML - DIAGRAMMES CREDITRUST

## Instructions d'Utilisation

1. Allez sur **https://www.plantuml.com/plantuml/uml/**
2. Copiez-collez le code UML de chaque diagramme
3. Cliquez sur "Submit" pour générer l'image
4. Téléchargez en PNG ou SVG

---

## 1️⃣ DIAGRAMME DE CLASSES

```plantuml
@startuml
skinparam classAttributeIconSize 0
skinparam backgroundColor #FFFFFF
skinparam class {
    BackgroundColor LightYellow
    BorderColor Black
    ArrowColor Black
}

class User {
    - id: Long
    - nom_complet: String
    - identifiant: String
    - email: String
    - telephone: String
    - password: String
    - role: Enum
    - is_active: Boolean
    - last_login_at: DateTime
    + apiTokens(): Collection
    + dossiers(): Collection
    + evaluations(): Collection
    + isAdmin(): Boolean
    + isAgent(): Boolean
}

class Dossier {
    - id: Long
    - reference: String
    - agent_id: Long
    - nom_demandeur: String
    - prenom_demandeur: String
    - telephone_demandeur: String
    - numero_piece_identite: String
    - age: Integer
    - sexe: Enum
    - ville: String
    - activite: String
    - revenu_mensuel_estime_fcfa: Decimal
    - anciennete_mobile_money_mois: Integer
    - volume_mm_mensuel_fcfa: Decimal
    - factures_cie_sodeci_payees_pct: Decimal
    - nb_credits_anterieurs: Integer
    - montant_demande_fcfa: Decimal
    - duree_mois: Integer
    - statut: Enum
    - observations_agent: Text
    + agent(): User
    + evaluations(): Collection
    + derniereEvaluation(): Evaluation
    + toModelVariables(): Array
    + calculerPlanRemboursement(): Array
}

class Evaluation {
    - id: Long
    - dossier_id: Long
    - agent_id: Long
    - probabilite_defaut: Decimal
    - probabilite_defaut_pct: Decimal
    - score: Integer
    - niveau_risque: Enum
    - version_modele: String
    - variables_transmises: JSON
    - message_analyse: Text
    - temps_reponse_ms: Integer
    + dossier(): Dossier
    + agent(): User
    + getColorClass(): String
    + getIconClass(): String
}

class ApiToken {
    - id: Long
    - user_id: Long
    - token_hash: String
    - device_name: String
    - last_used_at: DateTime
    - expires_at: DateTime
    + user(): User
}

class PythonScoringService {
    + evaluerDossier(Dossier): Array
    + getModelInfo(): Array
    - executeDirectMode(): Array
    - executeHttpMode(): Array
    - validateResponse(Array): Boolean
}

User "1" -- "0..*" Dossier : crée/gère >
User "1" -- "0..*" Evaluation : réalise >
User "1" -- "0..*" ApiToken : possède >
Dossier "1" -- "0..*" Evaluation : a >
PythonScoringService ..> Dossier : utilise

@enduml
```

---

## 2️⃣ DIAGRAMME DE CAS D'UTILISATION

```plantuml
@startuml
left to right direction
skinparam actorStyle awesome
skinparam backgroundColor #FFFFFF

actor "Agent de Crédit" as Agent
actor "Administrateur" as Admin
actor "Modèle ML Python" as ML

rectangle "CrediTrust - Système de Scoring" {
    
    usecase "Se connecter" as UC1
    usecase "Consulter le dashboard" as UC2
    usecase "Créer un dossier" as UC3
    usecase "Modifier un dossier" as UC4
    usecase "Lancer le scoring" as UC5
    usecase "Consulter les résultats" as UC6
    usecase "Imprimer le rapport PDF" as UC7
    usecase "Gérer les dossiers" as UC8
    usecase "Consulter l'historique" as UC9
    usecase "Modifier son profil" as UC10
    
    usecase "Gérer les utilisateurs" as UC11
    usecase "Créer un agent" as UC12
    usecase "Désactiver un agent" as UC13
    usecase "Consulter les statistiques globales" as UC14
    
    usecase "Calculer la probabilité de défaut" as UC15
    usecase "Générer le score" as UC16
}

Agent --> UC1
Agent --> UC2
Agent --> UC3
Agent --> UC4
Agent --> UC5
Agent --> UC6
Agent --> UC7
Agent --> UC8
Agent --> UC9
Agent --> UC10

Admin --> UC1
Admin --> UC2
Admin --> UC11
Admin --> UC12
Admin --> UC13
Admin --> UC14

UC5 ..> UC15 : <<include>>
UC15 ..> UC16 : <<include>>
UC5 --> ML : appelle

UC3 ..> UC8 : <<extend>>
UC4 ..> UC8 : <<extend>>

@enduml
```

---

## 3️⃣ DIAGRAMME DE SÉQUENCE - Scoring d'un Dossier

```plantuml
@startuml
skinparam backgroundColor #FFFFFF
skinparam sequenceMessageAlign center

actor "Agent" as Agent
participant "Frontend\nReact" as Frontend
participant "API Laravel\nBackend" as Backend
participant "PythonScoring\nService" as Service
participant "Modèle ML\nPython" as ML
database "MySQL\nDatabase" as DB

Agent -> Frontend: Remplit le formulaire\n(11 variables)
activate Frontend

Frontend -> Frontend: Validation des données
Frontend -> Backend: POST /api/dossiers\n(Créer dossier)
activate Backend

Backend -> DB: INSERT INTO dossiers
activate DB
DB --> Backend: Dossier créé (ID)
deactivate DB

Backend --> Frontend: Réponse: Dossier sauvegardé
deactivate Backend

Agent -> Frontend: Clique "Lancer Scoring"
Frontend -> Backend: POST /api/scoring/{id}
activate Backend

Backend -> Service: evaluerDossier(dossier)
activate Service

Service -> Service: Préparer les 11 variables\n+ calculer 4 ratios

Service -> ML: Appel script Python\npredict_bridge.py
activate ML

ML -> ML: Charger model.joblib
ML -> ML: predict_proba(variables)
ML -> ML: Calculer score (0-1000)
ML -> ML: Déterminer niveau de risque

ML --> Service: Retour JSON\n{proba, score, risque}
deactivate ML

Service --> Backend: Résultat du scoring
deactivate Service

Backend -> DB: INSERT INTO evaluations
activate DB
DB --> Backend: Évaluation créée
deactivate DB

Backend -> DB: UPDATE dossiers\nstatut = 'evalue'
activate DB
DB --> Backend: OK
deactivate DB

Backend --> Frontend: Réponse complète\n{score, risque, plan}
deactivate Backend

Frontend -> Frontend: Afficher jauge de score\net plan de remboursement

Frontend --> Agent: Résultat visible
deactivate Frontend

@enduml
```

---

## 4️⃣ DIAGRAMME DE SÉQUENCE - Authentification

```plantuml
@startuml
skinparam backgroundColor #FFFFFF

actor "Agent" as Agent
participant "Frontend\nReact" as Frontend
participant "API Laravel\nBackend" as Backend
database "MySQL\nDatabase" as DB

Agent -> Frontend: Saisit identifiant\net mot de passe
activate Frontend

Frontend -> Frontend: Validation du formulaire

Frontend -> Backend: POST /api/auth/login\n{identifiant, password}
activate Backend

Backend -> DB: SELECT * FROM users\nWHERE identifiant = ?
activate DB
DB --> Backend: User trouvé
deactivate DB

Backend -> Backend: Vérifier password\n(Bcrypt)

alt Authentification réussie
    Backend -> Backend: Générer token API\n(Bearer Token)
    
    Backend -> DB: INSERT INTO api_tokens
    activate DB
    DB --> Backend: Token créé
    deactivate DB
    
    Backend -> DB: UPDATE users\nlast_login_at = NOW()
    activate DB
    DB --> Backend: OK
    deactivate DB
    
    Backend --> Frontend: 200 OK\n{token, user}
    
    Frontend -> Frontend: Stocker token\nlocalStorage
    
    Frontend --> Agent: Redirection vers\nDashboard
    
else Authentification échouée
    Backend --> Frontend: 401 Unauthorized\n{erreur: "Identifiants invalides"}
    
    Frontend --> Agent: Afficher message\nd'erreur
end

deactivate Backend
deactivate Frontend

@enduml
```

---

## 5️⃣ DIAGRAMME D'ACTIVITÉS - Processus Complet de Scoring

```plantuml
@startuml
skinparam backgroundColor #FFFFFF
start

:Agent se connecte;

:Consulte le dashboard;

:Clique "Nouveau Dossier";

:Remplit les informations client;
note right
    - Identité demandeur
    - 11 variables ML
    - Montant et durée
end note

if (Toutes les données\nsont valides ?) then (Oui)
    :Enregistrer le dossier\ndans la base de données;
    
    :Clique "Lancer Scoring";
    
    fork
        :Préparer les 11 variables;
    fork again
        :Calculer les 4 ratios\nfinanciers;
    end fork
    
    :Envoyer au modèle ML Python;
    
    :Modèle charge model.joblib;
    
    :Calcul de la probabilité\nde défaut;
    
    :Transformation en score\n(0-1000);
    
    :Détermination du niveau\nde risque (Faible/Moyen/Élevé);
    
    if (Risque < 30% ?) then (Oui - Faible)
        :Taux d'intérêt: 18% annuel;
    elseif (Risque < 60% ?) then (Oui - Moyen)
        :Taux d'intérêt: 30% annuel;
    else (Élevé)
        :Taux d'intérêt: 42% annuel;
    endif
    
    :Calcul du plan de\nremboursement mensuel;
    
    :Enregistrer l'évaluation\ndans la base;
    
    :Afficher les résultats\nà l'agent;
    
    if (Agent approuve ?) then (Oui)
        :Statut = "favorable";
        :Imprimer le rapport PDF;
        stop
    else (Non)
        :Statut = "défavorable";
        :Ajouter observations;
        stop
    endif
    
else (Non)
    :Afficher les erreurs\nde validation;
    
    :Agent corrige les données;
    
    backward:Retour au formulaire;
endif

@enduml
```

---

## 6️⃣ DIAGRAMME D'ACTIVITÉS - Gestion des Utilisateurs (Admin)

```plantuml
@startuml
skinparam backgroundColor #FFFFFF

|Administrateur|
start

:Se connecte au système;

:Accède à "Gestion des Utilisateurs";

:Consulte la liste des agents;

if (Action choisie ?) then (Créer nouvel agent)
    :Clique "Nouvel utilisateur";
    
    :Remplit le formulaire;
    note right
        - Nom complet
        - Identifiant
        - Email
        - Téléphone
        - Mot de passe
        - Rôle (admin/agent)
    end note
    
    |Système|
    :Valider les données;
    
    if (Email/Identifiant\ndéjà existant ?) then (Oui)
        :Afficher erreur\n"Déjà utilisé";
        
        |Administrateur|
        :Corriger les informations;
        
        backward:Retour au formulaire;
    else (Non)
        :Hasher le mot de passe;
        
        :Créer l'utilisateur\ndans la base;
        
        :Envoyer email\nde confirmation;
        
        |Administrateur|
        :Confirmation\n"Utilisateur créé";
    endif
    
elseif (Action choisie ?) then (Modifier un agent)
    :Sélectionne l'agent;
    
    :Modifie les informations;
    
    |Système|
    :Mettre à jour la base;
    
    |Administrateur|
    :Confirmation\n"Utilisateur modifié";
    
elseif (Action choisie ?) then (Désactiver un agent)
    :Sélectionne l'agent;
    
    :Clique "Désactiver";
    
    |Système|
    :is_active = FALSE;
    
    :Révoquer tous les tokens\nde l'agent;
    
    |Administrateur|
    :Confirmation\n"Agent désactivé";
    
else (Réactiver un agent)
    :Sélectionne l'agent inactif;
    
    :Clique "Réactiver";
    
    |Système|
    :is_active = TRUE;
    
    |Administrateur|
    :Confirmation\n"Agent réactivé";
endif

stop

@enduml
```

---

## 7️⃣ DIAGRAMME D'ACTIVITÉS - Consultation du Dashboard

```plantuml
@startuml
skinparam backgroundColor #FFFFFF

start

:Agent se connecte;

|Système|
:Vérifier le token API;

if (Token valide ?) then (Oui)
    :Charger les informations\nde l'agent;
    
    fork
        :Compter les dossiers\ndu mois en cours;
    fork again
        :Compter les dossiers\napprouvés;
    fork again
        :Compter les dossiers\nrefusés;
    fork again
        :Calculer le taux\nd'approbation;
    end fork
    
    fork
        :Récupérer la répartition\npar niveau de risque;
    fork again
        :Récupérer les 10\nderniers dossiers;
    fork again
        :Calculer le score moyen;
    end fork
    
    :Générer les graphiques;
    note right
        - Pie chart (risques)
        - Bar chart (volumes)
        - Line chart (tendances)
    end note
    
    :Afficher le dashboard;
    
    |Agent|
    if (Action choisie ?) then (Créer dossier)
        :Redirection vers\nformulaire de création;
        stop
    elseif (Action choisie ?) then (Consulter dossiers)
        :Redirection vers\nliste des dossiers;
        stop
    elseif (Action choisie ?) then (Voir profil)
        :Redirection vers\nmon profil;
        stop
    else (Se déconnecter)
        |Système|
        :Supprimer le token;
        
        :Redirection vers\npage de connexion;
        stop
    endif
    
else (Non)
    :Afficher "Session expirée";
    
    :Redirection vers\npage de connexion;
    stop
endif

@enduml
```

---

## 8️⃣ DIAGRAMME DE COMPOSANTS

```plantuml
@startuml
skinparam backgroundColor #FFFFFF
skinparam componentStyle rectangle

package "Frontend - React" {
    component [App.jsx] as App
    component [Dashboard] as Dash
    component [DossierForm] as Form
    component [ScoreGauge] as Gauge
    component [PlanRemboursement] as Plan
    component [api.js] as ApiClient
}

package "Backend - Laravel" {
    component [AuthController] as AuthCtrl
    component [DossierController] as DossierCtrl
    component [ScoringController] as ScoreCtrl
    component [UserController] as UserCtrl
    component [PythonScoringService] as PyService
}

package "Machine Learning - Python" {
    component [predict_bridge.py] as PyScript
    component [model.joblib] as Model
    component [scoring_server.py] as FlaskServer
}

database "MySQL Database" {
    component [users] as UsersDB
    component [dossiers] as DossiersDB
    component [evaluations] as EvalsDB
    component [api_tokens] as TokensDB
}

App --> Dash
App --> Form
Dash --> Gauge
Form --> Plan
App --> ApiClient

ApiClient --> AuthCtrl : HTTP/REST
ApiClient --> DossierCtrl : HTTP/REST
ApiClient --> ScoreCtrl : HTTP/REST
ApiClient --> UserCtrl : HTTP/REST

AuthCtrl --> UsersDB
AuthCtrl --> TokensDB
DossierCtrl --> DossiersDB
UserCtrl --> UsersDB

ScoreCtrl --> PyService
PyService --> PyScript : Mode Direct
PyService --> FlaskServer : Mode HTTP

PyScript --> Model
FlaskServer --> Model

ScoreCtrl --> EvalsDB

@enduml
```

---

## 9️⃣ DIAGRAMME DE DÉPLOIEMENT

```plantuml
@startuml
skinparam backgroundColor #FFFFFF

node "Poste Agent" as Client {
    component [Navigateur Web\nChrome/Firefox] as Browser
    component [Application Mobile\nExpo Go] as Mobile
}

node "Serveur Web\nWAMP/XAMPP" as WebServer {
    component [Apache\nPort 8000] as Apache
    component [Frontend React\nPort 5173] as React
    
    node "Backend Laravel" as Laravel {
        component [API REST] as API
        component [PythonScoring\nService] as Service
    }
}

node "Serveur Python" as PyServer {
    component [Flask Server\nPort 5000] as Flask
    component [Modèle ML\nmodel.joblib] as MLModel
}

node "Serveur Base de Données" as DBServer {
    database [MySQL\nPort 3306] as MySQL
}

Browser --> React : HTTPS
Browser --> Apache : HTTP
Mobile --> Apache : HTTP

React --> API : REST API
API --> Service
Service --> Flask : HTTP
Flask --> MLModel

API --> MySQL : SQL
Laravel --> MySQL : SQL

@enduml
```

---

## 🎯 RÉSUMÉ DES DIAGRAMMES

### ✅ Créés:
1. **Diagramme de Classes** - Structure des modèles
2. **Diagramme de Cas d'Utilisation** - Fonctionnalités par acteur
3. **Diagramme de Séquence (Scoring)** - Flux détaillé du scoring
4. **Diagramme de Séquence (Auth)** - Processus de connexion
5. **Diagramme d'Activités (Scoring)** - Workflow complet
6. **Diagramme d'Activités (Admin)** - Gestion utilisateurs
7. **Diagramme d'Activités (Dashboard)** - Navigation agent
8. **Diagramme de Composants** - Architecture technique
9. **Diagramme de Déploiement** - Infrastructure

### 📝 Utilisation:
- Copiez le code PlantUML
- Collez sur **https://www.plantuml.com/plantuml/uml/**
- Téléchargez en PNG/SVG pour votre présentation

### 💡 Conseil:
Ces diagrammes couvrent tous les aspects UML nécessaires pour votre jury!
