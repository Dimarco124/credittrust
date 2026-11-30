import React from 'react';
import { DollarSign, TrendingUp, Calendar, Percent } from 'lucide-react';

export default function PlanRemboursement({ planRemboursement }) {
  if (!planRemboursement) {
    return (
      <div
        style={{
          padding: '28px 20px',
          textAlign: 'center',
          background: '#F8FAFC',
          borderRadius: 14,
          border: '1px dashed #CBD5E1',
        }}
      >
        <p style={{ fontWeight: 700, color: '#64748B', marginBottom: 6 }}>
          Plan de remboursement non disponible
        </p>
        <p style={{ fontSize: 13, color: '#64748B' }}>
          Lancez d'abord le scoring pour calculer les intérêts adaptés au risque.
        </p>
      </div>
    );
  }

  const {
    montant_prete,
    taux_interet_mensuel_pct,
    taux_interet_annuel_pct,
    duree_mois,
    mensualite_fcfa,
    total_a_payer_fcfa,
    total_interets_fcfa,
    marge_beneficiaire_pct,
    niveau_risque_applique,
  } = planRemboursement;

  // Couleur selon le niveau de risque
  let riskColor = '#059669'; // Vert (Faible)
  if (niveau_risque_applique === 'Moyen') {
    riskColor = '#D97706'; // Ambre
  } else if (niveau_risque_applique === 'Élevé') {
    riskColor = '#DC2626'; // Rouge
  }

  return (
    <div
      style={{
        background: 'linear-gradient(180deg, #FFFFFF 0%, #F8FAFC 100%)',
        border: '1px solid #E2E8F0',
        borderRadius: 16,
        padding: '22px 20px',
      }}
    >
      <div style={{ marginBottom: 16 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <span style={{ fontSize: 12, fontWeight: 700, color: '#64748B', textTransform: 'uppercase' }}>
            Plan de Remboursement & Rentabilité
          </span>
          <span
            style={{
              fontSize: 11,
              fontWeight: 700,
              color: riskColor,
              backgroundColor: `${riskColor}15`,
              padding: '4px 10px',
              borderRadius: 6,
              border: `1px solid ${riskColor}30`,
            }}
          >
            Risque: {niveau_risque_applique}
          </span>
        </div>
      </div>

      {/* Montants principaux */}
      <div
        style={{
          display: 'grid',
          gridTemplateColumns: '1fr 1fr',
          gap: 12,
          marginBottom: 16,
        }}
      >
        <div style={{ padding: 14, background: '#FFFFFF', borderRadius: 12, border: '1px solid #E2E8F0' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 6 }}>
            <DollarSign size={14} color="#64748B" />
            <span style={{ fontSize: 11, color: '#64748B', fontWeight: 600 }}>Montant Prêté</span>
          </div>
          <div style={{ fontSize: 20, fontWeight: 800, color: '#0F172A' }}>
            {montant_prete.toLocaleString()} FCFA
          </div>
        </div>

        <div style={{ padding: 14, background: '#FFFFFF', borderRadius: 12, border: '1px solid #E2E8F0' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 6 }}>
            <Calendar size={14} color="#64748B" />
            <span style={{ fontSize: 11, color: '#64748B', fontWeight: 600 }}>Mensualité</span>
          </div>
          <div style={{ fontSize: 20, fontWeight: 800, color: '#0F172A' }}>
            {mensualite_fcfa.toLocaleString()} FCFA
          </div>
          <div style={{ fontSize: 10, color: '#64748B', marginTop: 2 }}>
            sur {duree_mois} mois
          </div>
        </div>
      </div>

      {/* Taux d'intérêt */}
      <div
        style={{
          padding: 14,
          background: '#E8F5EE',
          borderRadius: 12,
          border: '1px solid #B7DFC8',
          marginBottom: 16,
        }}
      >
        <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 8 }}>
          <Percent size={14} color="#0B7A4F" />
          <span style={{ fontSize: 12, color: '#0B7A4F', fontWeight: 700 }}>Taux d'Intérêt Appliqué</span>
        </div>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <div>
            <div style={{ fontSize: 24, fontWeight: 800, color: '#0B7A4F' }}>
              {taux_interet_mensuel_pct}%
            </div>
            <div style={{ fontSize: 10, color: '#095E3D', marginTop: 2 }}>
              par mois
            </div>
          </div>
          <div style={{ textAlign: 'right' }}>
            <div style={{ fontSize: 18, fontWeight: 700, color: '#0B7A4F' }}>
              {taux_interet_annuel_pct}%
            </div>
            <div style={{ fontSize: 10, color: '#095E3D', marginTop: 2 }}>
              taux annuel
            </div>
          </div>
        </div>
      </div>

      {/* Rentabilité */}
      <div
        style={{
          display: 'grid',
          gridTemplateColumns: '1fr 1fr',
          gap: 12,
        }}
      >
        <div
          style={{
            padding: 14,
            background: 'linear-gradient(135deg, #DCFCE7 0%, #BBF7D0 100%)',
            borderRadius: 12,
            border: '1px solid #86EFAC',
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 6 }}>
            <TrendingUp size={14} color="#059669" />
            <span style={{ fontSize: 11, color: '#065F46', fontWeight: 600 }}>Intérêts Totaux</span>
          </div>
          <div style={{ fontSize: 18, fontWeight: 800, color: '#059669' }}>
            {total_interets_fcfa.toLocaleString()} FCFA
          </div>
          <div style={{ fontSize: 10, color: '#065F46', marginTop: 2 }}>
            Marge: {marge_beneficiaire_pct}%
          </div>
        </div>

        <div
          style={{
            padding: 14,
            background: '#FFFFFF',
            borderRadius: 12,
            border: '1px solid #E2E8F0',
          }}
        >
          <div style={{ fontSize: 11, color: '#64748B', fontWeight: 600, marginBottom: 6 }}>
            Total à Rembourser
          </div>
          <div style={{ fontSize: 18, fontWeight: 800, color: '#0F172A' }}>
            {total_a_payer_fcfa.toLocaleString()} FCFA
          </div>
          <div style={{ fontSize: 10, color: '#64748B', marginTop: 2 }}>
            Capital + Intérêts
          </div>
        </div>
      </div>

      {/* Note explicative */}
      <div
        style={{
          marginTop: 14,
          padding: '10px 12px',
          borderRadius: 10,
          background: '#EFF6FF',
          border: '1px solid #BFDBFE',
          fontSize: 11,
          color: '#1E40AF',
          lineHeight: 1.5,
        }}
      >
        <strong>Note:</strong> Le taux d'intérêt est ajusté automatiquement selon le niveau de risque évalué.
        Risque Faible: 1.5%/mois, Risque Moyen: 2.5%/mois, Risque Élevé: 3.5%/mois.
      </div>
    </div>
  );
}
