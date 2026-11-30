import React, { useState } from 'react';
import { Smartphone, Play, FolderPlus, ArrowLeft, CheckCircle2, ShieldCheck } from 'lucide-react';
import { formatFcfa } from '../api';
import { RiskBadge } from './ScoreGauge';

export default function MobileSimulatorView({
  user,
  dossiers,
  onSelectDossier,
  onRunScoring,
  onOpenNewDossier,
  scoringLoadingId,
}) {
  const [mobileScreen, setMobileScreen] = useState('list'); // 'list' | 'detail'
  const [mobileDossier, setMobileDossier] = useState(dossiers[0] || null);

  const openDetailOnPhone = (d) => {
    setMobileDossier(d);
    setMobileScreen('detail');
  };

  return (
    <div className="grid-2" style={{ gridTemplateColumns: '1fr 410px', alignItems: 'start', gap: 28 }}>
      {/* Colonne Gauche : Explication architecture React Native */}
      <div className="card">
        <span className="badge badge-encours" style={{ marginBottom: 10 }}>
          <Smartphone size={13} /> Application Mobile React Native
        </span>
        <h2 style={{ fontSize: 22, fontWeight: 800, marginBottom: 8 }}>
          Application Mobile Agent de Terrain
        </h2>
        <p style={{ fontSize: 14, color: '#475569', marginBottom: 18 }}>
          Le code source complet de l'application mobile <strong>React Native (Expo)</strong> est
          disponible dans le dossier <code>mobile-app/</code> du projet et connectÃ© Ã  la mÃªme API
          REST de la plateforme. Utilisez le tÃ©lÃ©phone interactif ci-contre pour dÃ©montrer ses
          fonctionnalitÃ©s en direct devant le jury.
        </p>

        <div
          style={{
            display: 'grid',
            gridTemplateColumns: '1fr 1fr',
            gap: 12,
            marginBottom: 20,
          }}
        >
          <div style={{ padding: 14, background: '#F8FAFC', borderRadius: 12, border: '1px solid #E2E8F0' }}>
            <div style={{ fontWeight: 700, fontSize: 13.5, color: '#EAB308', marginBottom: 4 }}>
              1. Connexion & SÃ©curitÃ©
            </div>
            <div style={{ fontSize: 12.5, color: '#64748B' }}>
              Authentification par jeton Bearer partagÃ© avec Laravel et blocage des comptes inactifs.
            </div>
          </div>

          <div style={{ padding: 14, background: '#F8FAFC', borderRadius: 12, border: '1px solid #E2E8F0' }}>
            <div style={{ fontWeight: 700, fontSize: 13.5, color: '#EAB308', marginBottom: 4 }}>
              2. Saisie Terrain Ergonomique
            </div>
            <div style={{ fontSize: 12.5, color: '#64748B' }}>
              Boutons tactiles larges pour saisir les donnÃ©es Mobile Money et CIE/SODECI en clientÃ¨le.
            </div>
          </div>

          <div style={{ padding: 14, background: '#F8FAFC', borderRadius: 12, border: '1px solid #E2E8F0' }}>
            <div style={{ fontWeight: 700, fontSize: 13.5, color: '#EAB308', marginBottom: 4 }}>
              3. Lancement du Scoring
            </div>
            <div style={{ fontSize: 12.5, color: '#64748B' }}>
              Envoi des 11 variables au modÃ¨le Python et rÃ©ception du score en quelques secondes.
            </div>
          </div>

          <div style={{ padding: 14, background: '#F8FAFC', borderRadius: 12, border: '1px solid #E2E8F0' }}>
            <div style={{ fontWeight: 700, fontSize: 13.5, color: '#EAB308', marginBottom: 4 }}>
              4. RÃ©sultat Lisible sur 1000
            </div>
            <div style={{ fontSize: 12.5, color: '#64748B' }}>
              Jauge de progression colorÃ©e (Faible, Moyen, Ã‰levÃ©) et mention d'aide Ã  la dÃ©cision.
            </div>
          </div>
        </div>

        <div
          style={{
            padding: 14,
            background: '#FFFBEB',
            border: '1px solid #FDE68A',
            borderRadius: 12,
            fontSize: 13,
            color: '#EAB308',
          }}
        >
          <strong>Architecture des fichiers React Native crÃ©Ã©s :</strong>
          <ul style={{ marginTop: 6, paddingLeft: 18, lineHeight: 1.7 }}>
            <li>
              <code>mobile-app/App.js</code> : Ã‰crans Connexion, Liste des dossiers, CrÃ©ation et
              RÃ©sultat du scoring.
            </li>
            <li>
              <code>mobile-app/src/components/MobileScoreCard.js</code> : Carte de score sur 1000
              adaptÃ©e aux Ã©crans de tÃ©lÃ©phone.
            </li>
            <li>
              <code>mobile-app/src/api/client.js</code> : Client HTTP connectÃ© au backend Laravel.
            </li>
          </ul>
        </div>
      </div>

      {/* Colonne Droite : ChÃ¢ssis Smartphone Interactif */}
      <div
        style={{
          width: 390,
          margin: '0 auto',
          background: '#0F172A',
          borderRadius: 42,
          padding: 12,
          boxShadow: '0 25px 50px -12px rgba(15, 23, 42, 0.25)',
          border: '4px solid #334155',
        }}
      >
        {/* Encoche haut-parleur tÃ©lÃ©phone */}
        <div
          style={{
            width: 110,
            height: 6,
            background: '#334155',
            borderRadius: 999,
            margin: '4px auto 10px',
          }}
        />

        {/* Ã‰cran interne du tÃ©lÃ©phone (ThÃ¨me Clair) */}
        <div
          style={{
            background: '#F8FAFC',
            borderRadius: 30,
            height: 670,
            display: 'flex',
            flexDirection: 'column',
            overflow: 'hidden',
          }}
        >
          {/* En-tÃªte de l'application mobile */}
          <div
            style={{
              background: '#FFFFFF',
              padding: '14px 16px',
              borderBottom: '1px solid #E2E8F0',
              display: 'flex',
              justifyContent: 'space-between',
              alignItems: 'center',
            }}
          >
            <div style={{ display: 'flex', alignItems: 'center', gap: 9 }}>
              <div style={{ 
                width: 32, 
                height: 32, 
                borderRadius: '50%',
                backgroundColor: '#EAB308',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                color: 'white',
                fontWeight: 'bold',
                fontSize: 14
              }}>FS</div>
              <div>
                <div style={{ fontWeight: 800, fontSize: 14, color: '#0F172A' }}>
                  CrediTrust Mobile
                </div>
                <div style={{ fontSize: 11, color: '#64748B' }}>{user.nom_complet}</div>
              </div>
            </div>
            <span className="badge badge-faible" style={{ fontSize: 10.5 }}>
              En ligne
            </span>
          </div>

          {/* Barre de navigation interne mobile */}
          <div
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr',
              gap: 6,
              padding: '8px 12px',
              background: '#FFFFFF',
              borderBottom: '1px solid #E2E8F0',
            }}
          >
            <button
              className={`btn btn-sm ${mobileScreen === 'list' ? 'btn-primary' : 'btn-outline'}`}
              onClick={() => setMobileScreen('list')}
            >
              Dossiers ({dossiers.length})
            </button>
            <button className="btn btn-sm btn-outline" onClick={onOpenNewDossier}>
              <FolderPlus size={13} /> + Nouveau
            </button>
          </div>

          {/* Contenu dÃ©roulant du tÃ©lÃ©phone */}
          <div style={{ flex: 1, overflowY: 'auto', padding: 12 }}>
            {mobileScreen === 'list' && (
              <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                {dossiers.map((d) => {
                  const ev = d.derniere_evaluation;
                  return (
                    <div
                      key={d.id}
                      onClick={() => openDetailOnPhone(d)}
                      style={{
                        background: '#FFFFFF',
                        border: '1px solid #E2E8F0',
                        borderRadius: 14,
                        padding: 13,
                        cursor: 'pointer',
                        boxShadow: '0 1px 3px rgba(15,23,42,0.04)',
                      }}
                    >
                      <div
                        style={{
                          display: 'flex',
                          justifyContent: 'space-between',
                          alignItems: 'center',
                          marginBottom: 5,
                        }}
                      >
                        <span className="font-mono" style={{ fontSize: 12, fontWeight: 800, color: '#EAB308' }}>
                          {d.reference}
                        </span>
                        <RiskBadge niveau={ev?.niveau_risque} />
                      </div>

                      <div style={{ fontWeight: 800, fontSize: 14.5, color: '#0F172A' }}>
                        {d.nom_demandeur} {d.prenom_demandeur}
                      </div>
                      <div style={{ fontSize: 11.5, color: '#64748B', marginBottom: 8 }}>
                        {d.age} ans â€¢ {d.ville} â€¢ {d.activite}
                      </div>

                      <div
                        style={{
                          display: 'flex',
                          justifyContent: 'space-between',
                          alignItems: 'center',
                          paddingTop: 8,
                          borderTop: '1px solid #F1F5F9',
                        }}
                      >
                        <div>
                          <div style={{ fontSize: 10.5, color: '#64748B' }}>Montant demandÃ©</div>
                          <div className="font-mono" style={{ fontSize: 13, fontWeight: 800 }}>
                            {formatFcfa(d.montant_demande_fcfa)}
                          </div>
                        </div>

                        <div className="font-mono" style={{ fontSize: 13, fontWeight: 800, color: '#D97706' }}>
                          {ev ? `${ev.score} / 1000 â†’` : 'Scorer â†’'}
                        </div>
                      </div>
                    </div>
                  );
                })}
              </div>
            )}

            {mobileScreen === 'detail' && mobileDossier && (
              <div>
                <button
                  className="btn btn-outline btn-sm"
                  style={{ marginBottom: 10 }}
                  onClick={() => setMobileScreen('list')}
                >
                  <ArrowLeft size={13} /> Retour aux dossiers
                </button>

                <div
                  style={{
                    background: '#FFFFFF',
                    borderRadius: 14,
                    border: '1px solid #E2E8F0',
                    padding: 14,
                    marginBottom: 10,
                  }}
                >
                  <div className="font-mono" style={{ fontSize: 12, fontWeight: 800, color: '#EAB308' }}>
                    {mobileDossier.reference}
                  </div>
                  <div style={{ fontSize: 17, fontWeight: 800, marginTop: 2 }}>
                    {mobileDossier.nom_demandeur} {mobileDossier.prenom_demandeur}
                  </div>
                  <div style={{ fontSize: 12, color: '#64748B', marginBottom: 10 }}>
                    {mobileDossier.age} ans â€¢ {mobileDossier.ville} â€¢ {mobileDossier.activite}
                  </div>

                  {mobileDossier.derniere_evaluation ? (
                    <div
                      style={{
                        background: '#F8FAFC',
                        borderRadius: 12,
                        padding: 12,
                        border: '1px solid #E2E8F0',
                        textAlign: 'center',
                        marginBottom: 10,
                      }}
                    >
                      <div style={{ fontSize: 11, color: '#64748B', fontWeight: 700 }}>
                        SCORE DE SOLVABILITÃ‰ SUR 1000
                      </div>
                      <div
                        className="font-display"
                        style={{ fontSize: 36, fontWeight: 800, color: '#0F172A', marginVertical: 4 }}
                      >
                        {mobileDossier.derniere_evaluation.score}{' '}
                        <span style={{ fontSize: 14, color: '#64748B' }}>/ 1000</span>
                      </div>
                      <RiskBadge niveau={mobileDossier.derniere_evaluation.niveau_risque} />
                      <div style={{ fontSize: 12, color: '#475569', marginTop: 6 }}>
                        ProbabilitÃ© de dÃ©faut :{' '}
                        <strong>{mobileDossier.derniere_evaluation.probabilite_defaut_pct}%</strong> |
                        ModÃ¨le : <strong>{mobileDossier.derniere_evaluation.version_modele}</strong>
                      </div>
                    </div>
                  ) : (
                    <div
                      style={{
                        padding: 12,
                        background: '#FFFBEB',
                        borderRadius: 10,
                        fontSize: 12,
                        color: '#EAB308',
                        marginBottom: 10,
                      }}
                    >
                      Ce dossier est en attente d'Ã©valuation par le modÃ¨le Python.
                    </div>
                  )}

                  <button
                    className="btn btn-primary"
                    style={{ width: '100%' }}
                    disabled={scoringLoadingId === mobileDossier.id}
                    onClick={async () => {
                      await onRunScoring(mobileDossier.id);
                    }}
                  >
                    <Play size={15} />{' '}
                    {scoringLoadingId === mobileDossier.id
                      ? 'Analyse en cours...'
                      : 'Lancer l'évaluation'}
                  </button>

                  <button
                    className="btn btn-outline btn-sm"
                    style={{ width: '100%', marginTop: 8 }}
                    onClick={() => onSelectDossier(mobileDossier.id)}
                  >
                    Ouvrir la fiche complÃ¨te Web
                  </button>
                </div>

                <div
                  style={{
                    background: '#FFFFFF',
                    borderRadius: 14,
                    border: '1px solid #E2E8F0',
                    padding: 13,
                    fontSize: 12.5,
                  }}
                >
                  <div style={{ fontWeight: 700, color: '#EAB308', marginBottom: 8 }}>
                    Variables ClÃ©s (Mobile Money & CIE/SODECI)
                  </div>
                  <div style={{ display: 'flex', justifyContent: 'space-between', padding: '5px 0', borderBottom: '1px solid #F1F5F9' }}>
                    <span style={{ color: '#64748B' }}>Revenu mensuel</span>
                    <strong className="font-mono">{formatFcfa(mobileDossier.revenu_mensuel_estime_fcfa)}</strong>
                  </div>
                  <div style={{ display: 'flex', justifyContent: 'space-between', padding: '5px 0', borderBottom: '1px solid #F1F5F9' }}>
                    <span style={{ color: '#64748B' }}>Montant demandÃ©</span>
                    <strong className="font-mono">{formatFcfa(mobileDossier.montant_demande_fcfa)}</strong>
                  </div>
                  <div style={{ display: 'flex', justifyContent: 'space-between', padding: '5px 0', borderBottom: '1px solid #F1F5F9' }}>
                    <span style={{ color: '#64748B' }}>AnciennetÃ© Mobile Money</span>
                    <strong className="font-mono">{mobileDossier.anciennete_mobile_money_mois} mois</strong>
                  </div>
                  <div style={{ display: 'flex', justifyContent: 'space-between', padding: '5px 0' }}>
                    <span style={{ color: '#64748B' }}>Factures CIE/SODECI</span>
                    <strong className="font-mono">{Math.round(mobileDossier.factures_cie_sodeci_payees_pct * 100)} %</strong>
                  </div>
                </div>
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}

