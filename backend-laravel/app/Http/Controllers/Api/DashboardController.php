<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Dossier;
use App\Models\Evaluation;
use App\Models\User;
use App\Services\PythonScoringService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class DashboardController extends Controller
{
    public function __construct(
        private readonly PythonScoringService $scoringService
    ) {}

    /**
     * Endpoint de santé rapide (keep-alive sans requête DB).
     */
    public function ping(): JsonResponse
    {
        return response()->json(['status' => 'ok']);
    }

    /**
     * Consulter un tableau de bord présentant le nombre de dossiers,
     * les dossiers en cours, les évaluations réalisées et la répartition des niveaux de risque.
     */
    public function index(Request $request): JsonResponse
    {
        $dossierStats = Dossier::selectRaw("
            COUNT(*) as total_dossiers,
            SUM(CASE WHEN statut = 'en_cours' THEN 1 ELSE 0 END) as dossiers_en_cours,
            SUM(CASE WHEN statut != 'en_cours' THEN 1 ELSE 0 END) as dossiers_evalues,
            COALESCE(SUM(montant_demande_fcfa), 0) as montant_total_demande_fcfa
        ")->first();

        $evalStats = Evaluation::selectRaw("
            COUNT(*) as total_evaluations,
            COALESCE(AVG(score), 0) as score_moyen,
            SUM(CASE WHEN niveau_risque = 'Faible' THEN 1 ELSE 0 END) as risque_faible,
            SUM(CASE WHEN niveau_risque = 'Moyen' THEN 1 ELSE 0 END) as risque_moyen,
            SUM(CASE WHEN niveau_risque = 'Élevé' THEN 1 ELSE 0 END) as risque_eleve
        ")->first();

        $repartitionRisque = [
            'Faible' => (int) ($evalStats->risque_faible ?? 0),
            'Moyen' => (int) ($evalStats->risque_moyen ?? 0),
            'Élevé' => (int) ($evalStats->risque_eleve ?? 0),
        ];

        // Répartition des dossiers par activité
        $parActivite = Dossier::select('activite', DB::raw('COUNT(*) as total'))
            ->groupBy('activite')
            ->orderByDesc('total')
            ->get();

        // 5 dernières évaluations réalisées
        $dernieresEvaluations = Evaluation::with([
            'dossier:id,reference,nom_demandeur,prenom_demandeur,ville,activite,montant_demande_fcfa',
            'agent:id,nom_complet,identifiant',
        ])->orderByDesc('created_at')->limit(5)->get();

        $stats = [
            'total_dossiers' => (int) ($dossierStats->total_dossiers ?? 0),
            'dossiers_en_cours' => (int) ($dossierStats->dossiers_en_cours ?? 0),
            'dossiers_evalues' => (int) ($dossierStats->dossiers_evalues ?? 0),
            'evaluations_realisees' => (int) ($evalStats->total_evaluations ?? 0),
            'score_moyen_sur_1000' => (int) round((float) ($evalStats->score_moyen ?? 0), 0),
            'montant_total_demande_fcfa' => (float) ($dossierStats->montant_total_demande_fcfa ?? 0),
            'repartition_niveaux_risque' => $repartitionRisque,
            'repartition_par_activite' => $parActivite,
            'dernieres_evaluations' => $dernieresEvaluations,
        ];

        // Statistiques complémentaires sur les comptes si l'utilisateur est Administrateur
        if ($request->user()->isAdmin()) {
            $userStats = User::selectRaw("
                COUNT(*) as total_comptes,
                SUM(CASE WHEN role = 'agent' AND is_active = 1 THEN 1 ELSE 0 END) as agents_actifs,
                SUM(CASE WHEN is_active = 0 THEN 1 ELSE 0 END) as comptes_desactives
            ")->first();

            $stats['utilisateurs'] = [
                'total_comptes' => (int) ($userStats->total_comptes ?? 0),
                'agents_actifs' => (int) ($userStats->agents_actifs ?? 0),
                'comptes_desactives' => (int) ($userStats->comptes_desactives ?? 0),
            ];
        }

        return response()->json([
            'status' => 'success',
            'data' => $stats,
        ]);
    }

    /**
     * Consulter les paramètres généraux et les informations relatives au modèle.
     */
    public function modelSettings(): JsonResponse
    {
        return response()->json([
            'status' => 'success',
            'data' => $this->scoringService->getModelInfo(),
        ]);
    }
}

