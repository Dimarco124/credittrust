<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Dossier extends Model
{
    public const VILLES_AUTORISEES = [
        'Abengourou', 'Abidjan', 'Bouaké', 'Daloa', 'Divo',
        'Gagnoa', 'Korhogo', 'Man', 'San-Pédro', 'Yamoussoukro',
    ];

    public const ACTIVITES_AUTORISEES = [
        'agriculture', 'artisanat', 'commerce', 'couture',
        'restauration', 'salarie', 'transport',
    ];

    public const VARIABLES_MODELE = [
        'age',
        'sexe',
        'ville',
        'activite',
        'revenu_mensuel_estime_fcfa',
        'anciennete_mobile_money_mois',
        'volume_mm_mensuel_fcfa',
        'factures_cie_sodeci_payees_pct',
        'nb_credits_anterieurs',
        'montant_demande_fcfa',
        'duree_mois',
    ];

    protected $fillable = [
        'reference',
        'agent_id',
        'nom_demandeur',
        'prenom_demandeur',
        'telephone_demandeur',
        'numero_piece_identite',
        'age',
        'sexe',
        'ville',
        'activite',
        'revenu_mensuel_estime_fcfa',
        'anciennete_mobile_money_mois',
        'volume_mm_mensuel_fcfa',
        'factures_cie_sodeci_payees_pct',
        'nb_credits_anterieurs',
        'montant_demande_fcfa',
        'duree_mois',
        'statut',
        'observations_agent',
    ];

    protected function casts(): array
    {
        return [
            'age' => 'integer',
            'revenu_mensuel_estime_fcfa' => 'float',
            'anciennete_mobile_money_mois' => 'integer',
            'volume_mm_mensuel_fcfa' => 'float',
            'factures_cie_sodeci_payees_pct' => 'float',
            'nb_credits_anterieurs' => 'integer',
            'montant_demande_fcfa' => 'float',
            'duree_mois' => 'integer',
        ];
    }

    public function agent(): BelongsTo
    {
        return $this->belongsTo(User::class, 'agent_id');
    }

    public function evaluations(): HasMany
    {
        return $this->hasMany(Evaluation::class)->orderByDesc('created_at');
    }

    public function derniereEvaluation(): HasOne
    {
        return $this->hasOne(Evaluation::class)->latestOfMany();
    }

    /**
     * Retourne uniquement les 11 variables nécessaires au modèle Python.
     */
    public function toModelVariables(): array
    {
        return [
            'age' => (int) $this->age,
            'sexe' => (string) $this->sexe,
            'ville' => (string) $this->ville,
            'activite' => (string) $this->activite,
            'revenu_mensuel_estime_fcfa' => (float) $this->revenu_mensuel_estime_fcfa,
            'anciennete_mobile_money_mois' => (int) $this->anciennete_mobile_money_mois,
            'volume_mm_mensuel_fcfa' => (float) $this->volume_mm_mensuel_fcfa,
            'factures_cie_sodeci_payees_pct' => (float) $this->factures_cie_sodeci_payees_pct,
            'nb_credits_anterieurs' => (int) $this->nb_credits_anterieurs,
            'montant_demande_fcfa' => (float) $this->montant_demande_fcfa,
            'duree_mois' => (int) $this->duree_mois,
        ];
    }

    /**
     * Calcule les intérêts et le plan de remboursement selon le niveau de risque.
     * Taux d'intérêt variables selon le risque évalué.
     */
    public function calculerPlanRemboursement(): array
    {
        // Taux d'intérêt mensuels selon le niveau de risque
        $tauxMensuel = match($this->derniereEvaluation?->niveau_risque ?? 'Moyen') {
            'Faible' => 0.015,  // 1.5% par mois (18% annuel) - Bon client
            'Moyen' => 0.025,   // 2.5% par mois (30% annuel) - Risque modéré
            'Élevé' => 0.035,   // 3.5% par mois (42% annuel) - Risque élevé
            default => 0.025,
        };

        $capital = $this->montant_demande_fcfa;
        $duree = max($this->duree_mois, 1);

        // Calcul de la mensualité avec intérêts composés
        $facteur = pow(1 + $tauxMensuel, $duree);
        $mensualite = round(($capital * $tauxMensuel * $facteur) / ($facteur - 1), 2);

        $totalAPayer = $mensualite * $duree;
        $totalInterets = $totalAPayer - $capital;
        $tauxAnnuel = round($tauxMensuel * 12 * 100, 2);

        return [
            'montant_prete' => $capital,
            'taux_interet_mensuel_pct' => round($tauxMensuel * 100, 2),
            'taux_interet_annuel_pct' => $tauxAnnuel,
            'duree_mois' => $duree,
            'mensualite_fcfa' => $mensualite,
            'total_a_payer_fcfa' => round($totalAPayer, 2),
            'total_interets_fcfa' => round($totalInterets, 2),
            'marge_beneficiaire_pct' => round(($totalInterets / $capital) * 100, 2),
            'niveau_risque_applique' => $this->derniereEvaluation?->niveau_risque ?? 'Non évalué',
        ];
    }
}

