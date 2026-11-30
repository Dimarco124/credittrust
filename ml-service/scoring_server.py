import os
import sys
from flask import Flask, jsonify, request
from flask_cors import CORS

from predict_bridge import FinancialRatiosTransformer, load_model, predict_from_dict

# Assure que pickle/joblib trouve FinancialRatiosTransformer même sous gunicorn
sys.modules.setdefault("__main__", sys.modules[__name__])
setattr(sys.modules["__main__"], "FinancialRatiosTransformer", FinancialRatiosTransformer)

app = Flask(__name__)
CORS(app)

DEFAULT_MODEL_PATH = os.path.join(os.path.dirname(__file__), "model_scoring_microfinance_v1.joblib")
MODEL_PATH = os.environ.get("PYTHON_ML_MODEL_PATH", DEFAULT_MODEL_PATH)
model = load_model(MODEL_PATH)


@app.get("/")
@app.get("/health")
def health():
    return jsonify({
        "status": "ok",
        "message": "Serveur de scoring opérationnel",
        "model_loaded": model is not None,
    })


@app.post("/predict")
def predict():
    try:
        payload = request.get_json(force=True)
        if not isinstance(payload, dict):
            return jsonify({"status": "error", "message": "Payload JSON invalide."}), 400
        result = predict_from_dict(model, payload)
        return jsonify({"status": "success", "data": result})
    except KeyError as exc:
        return jsonify({"status": "error", "message": f"Variable manquante : {exc}"}), 422
    except Exception as exc:
        return jsonify({"status": "error", "message": str(exc)}), 500


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port, debug=False)

