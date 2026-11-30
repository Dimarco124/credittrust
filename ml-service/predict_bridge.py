import json
import os
import sys
import joblib
import numpy as np
import pandas as pd
from sklearn.base import BaseEstimator, TransformerMixin

MODEL_VERSION = "v1.0.0"

REQUIRED_INPUT_FEATURES = [
    "age",
    "revenu_mensuel_estime_fcfa",
    "anciennete_mobile_money_mois",
    "volume_mm_mensuel_fcfa",
    "factures_cie_sodeci_payees_pct",
    "nb_credits_anterieurs",
    "montant_demande_fcfa",
    "duree_mois",
    "sexe",
    "ville",
    "activite",
]


class FinancialRatiosTransformer(BaseEstimator, TransformerMixin):
    """Transformateur scikit-learn qui ajoute automatiquement les 4 ratios financiers."""

    def fit(self, X, y=None):
        return self

    def transform(self, X):
        data = X.copy()
        duree_safe = np.maximum(data["duree_mois"].astype(float), 1.0)
        revenu_safe = np.maximum(data["revenu_mensuel_estime_fcfa"].astype(float), 1.0)
        montant = data["montant_demande_fcfa"].astype(float)
        volume_mm = data["volume_mm_mensuel_fcfa"].astype(float)

        data["mensualite_theorique_fcfa"] = montant / duree_safe
        data["taux_effort_mensuel"] = data["mensualite_theorique_fcfa"] / revenu_safe
        data["ratio_mm_sur_revenu"] = volume_mm / revenu_safe
        data["ratio_montant_sur_revenu_annuel"] = montant / (revenu_safe * 12.0)
        return data


def load_model(model_path: str):
    """Charge le pipeline joblib depuis le disque."""
    if not os.path.exists(model_path):
        raise FileNotFoundError(f"Modèle introuvable : {model_path}")
    return joblib.load(model_path)


def predict_from_dict(model, payload: dict) -> dict:
    """Calcule la probabilité de défaut, le score (0-1000) et le niveau de risque."""
    row = {col: payload[col] for col in REQUIRED_INPUT_FEATURES}
    df = pd.DataFrame([row])

    prob_defaut = float(model.predict_proba(df)[0, 1])
    prob_defaut = max(0.0, min(1.0, prob_defaut))
    prob_pct = round(prob_defaut * 100.0, 2)
    score = int(round((1.0 - prob_defaut) * 1000))

    if prob_defaut < 0.30:
        niveau_risque = "Faible"
        message = "Profil présentant un risque faible de défaut de paiement. Avis favorable recommandé."
    elif prob_defaut < 0.60:
        niveau_risque = "Moyen"
        message = "Profil présentant un risque modéré. Analyse complémentaire des garanties conseillée."
    else:
        niveau_risque = "Élevé"
        message = "Profil présentant un risque élevé de défaut de paiement. Prudence recommandée."

    return {
        "probabilite_defaut": round(prob_defaut, 4),
        "probabilite_defaut_pct": prob_pct,
        "score": score,
        "niveau_risque": niveau_risque,
        "version_modele": MODEL_VERSION,
        "message_analyse": message,
    }


def main():
    try:
        model_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
            os.path.dirname(__file__), "model_scoring_microfinance_v1.joblib"
        )
        raw_input = sys.stdin.read().strip()
        if not raw_input:
            raise ValueError("Aucune donnée JSON reçue sur stdin.")

        payload = json.loads(raw_input)
        model = load_model(model_path)
        result = predict_from_dict(model, payload)
        print(json.dumps({"status": "success", "data": result}, ensure_ascii=False))
    except Exception as exc:
        print(json.dumps({"status": "error", "message": str(exc)}, ensure_ascii=False))
        sys.exit(1)


if __name__ == "__main__":
    main()

