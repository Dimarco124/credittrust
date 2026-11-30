# Script PowerShell pour restaurer App.jsx via Shadow Copy
# Auteur: Assistant Kiro
# Date: 23 novembre 2026

$Host.UI.RawUI.WindowTitle = "Restauration App.jsx via Shadow Copy"
Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  RESTAURATION DE App.jsx VIA SHADOW COPY" -ForegroundColor Yellow
Write-Host "  Plateforme CrediTrust - Microfinance" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Chemins
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$targetFile = Join-Path $projectRoot "frontend-web\src\App.jsx"
$backupDir = Join-Path $projectRoot "frontend-web\src\.backup"
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

Write-Host "[INFO] Répertoire du projet: $projectRoot" -ForegroundColor Gray
Write-Host "[INFO] Fichier cible: $targetFile" -ForegroundColor Gray
Write-Host ""

# Vérifier que le fichier existe
if (-not (Test-Path $targetFile)) {
    Write-Host "[ERREUR] Le fichier App.jsx n'existe pas !" -ForegroundColor Red
    Write-Host "[INFO] Chemin attendu: $targetFile" -ForegroundColor Yellow
    pause
    exit 1
}

# Créer le dossier de backup s'il n'existe pas
if (-not (Test-Path $backupDir)) {
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
    Write-Host "[OK] Dossier de backup créé" -ForegroundColor Green
}

# Sauvegarder le fichier corrompu
Write-Host "[1/4] Sauvegarde du fichier actuel (corrompu)..." -ForegroundColor Cyan
$backupFile = Join-Path $backupDir "App_avant_restauration_$timestamp.jsx"
try {
    Copy-Item $targetFile $backupFile -Force
    Write-Host "[OK] Sauvegarde créée: $backupFile" -ForegroundColor Green
} catch {
    Write-Host "[ATTENTION] Impossible de créer la sauvegarde" -ForegroundColor Yellow
}
Write-Host ""

# Vérifier la disponibilité de Shadow Copy
Write-Host "[2/4] Vérification de Shadow Copy..." -ForegroundColor Cyan

try {
    $shadowCopies = Get-WmiObject -Class Win32_ShadowCopy -ErrorAction Stop | 
        Where-Object { $_.VolumeName -eq (Get-Item $targetFile).PSDrive.Root }
    
    if ($shadowCopies.Count -eq 0) {
        Write-Host "[ATTENTION] Aucune Shadow Copy trouvée sur ce volume" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "SOLUTION ALTERNATIVE:" -ForegroundColor Cyan
        Write-Host "1. Clic droit sur App.jsx dans l'Explorateur" -ForegroundColor White
        Write-Host "2. Sélectionnez 'Restaurer les versions précédentes'" -ForegroundColor White
        Write-Host "3. Choisissez une version avant le 23/11/2026" -ForegroundColor White
        Write-Host ""
        pause
        exit 1
    }
    
    Write-Host "[OK] $($shadowCopies.Count) Shadow Copy(ies) trouvée(s)" -ForegroundColor Green
    Write-Host ""
    
} catch {
    Write-Host "[ATTENTION] Impossible de vérifier Shadow Copy" -ForegroundColor Yellow
    Write-Host "[INFO] Utilisez la méthode manuelle (clic droit > Restaurer versions précédentes)" -ForegroundColor Gray
    Write-Host ""
    pause
    exit 1
}

# Lister les Shadow Copies disponibles
Write-Host "[3/4] Shadow Copies disponibles:" -ForegroundColor Cyan
$index = 1
$shadowList = @()

foreach ($shadow in $shadowCopies | Sort-Object InstallDate -Descending) {
    $date = [Management.ManagementDateTimeConverter]::ToDateTime($shadow.InstallDate)
    
    # Ne montrer que les copies créées avant aujourd'hui (avant la corruption)
    if ($date -lt (Get-Date).Date) {
        Write-Host "  [$index] $($date.ToString('dd/MM/yyyy HH:mm:ss'))" -ForegroundColor White
        $shadowList += @{
            Index = $index
            Shadow = $shadow
            Date = $date
        }
        $index++
    }
}

if ($shadowList.Count -eq 0) {
    Write-Host "[ATTENTION] Aucune Shadow Copy disponible avant aujourd'hui" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "SOLUTION ALTERNATIVE:" -ForegroundColor Cyan
    Write-Host "Utilisez Git restore ou téléchargez depuis GitHub" -ForegroundColor White
    Write-Host ""
    pause
    exit 1
}

Write-Host ""
Write-Host "[4/4] Sélection de la version à restaurer..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Quelle version voulez-vous restaurer ?" -ForegroundColor Yellow
Write-Host "(Tapez le numéro ou appuyez sur Entrée pour la plus récente)" -ForegroundColor Gray
Write-Host ""
Write-Host -NoNewline "Votre choix [1-$($shadowList.Count)] (défaut=1): " -ForegroundColor Cyan

$userChoice = Read-Host

if ([string]::IsNullOrWhiteSpace($userChoice)) {
    $userChoice = 1
}

$selectedIndex = [int]$userChoice - 1

if ($selectedIndex -lt 0 -or $selectedIndex -ge $shadowList.Count) {
    Write-Host "[ERREUR] Choix invalide" -ForegroundColor Red
    pause
    exit 1
}

$selectedShadow = $shadowList[$selectedIndex].Shadow
$selectedDate = $shadowList[$selectedIndex].Date

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  RESTAURATION EN COURS..." -ForegroundColor Yellow
Write-Host "  Version du: $($selectedDate.ToString('dd/MM/yyyy HH:mm:ss'))" -ForegroundColor White
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Construire le chemin dans la Shadow Copy
$shadowPath = $selectedShadow.DeviceObject + "\"
$relativePath = $targetFile.Substring(3) # Enlever "C:\"
$sourceFile = $shadowPath + $relativePath

Write-Host "[INFO] Chemin source: $sourceFile" -ForegroundColor Gray

try {
    # Vérifier que le fichier existe dans la Shadow Copy
    if (-not (Test-Path $sourceFile)) {
        Write-Host "[ERREUR] Le fichier n'existe pas dans cette Shadow Copy" -ForegroundColor Red
        pause
        exit 1
    }
    
    # Copier depuis la Shadow Copy
    Copy-Item $sourceFile $targetFile -Force
    
    Write-Host ""
    Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
    Write-Host "  ✓ RESTAURATION RÉUSSIE !" -ForegroundColor Green
    Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
    Write-Host ""
    Write-Host "[SUCCÈS] App.jsx a été restauré depuis la Shadow Copy" -ForegroundColor Green
    Write-Host "[INFO] Version restaurée: $($selectedDate.ToString('dd/MM/yyyy HH:mm:ss'))" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "PROCHAINES ÉTAPES:" -ForegroundColor Yellow
    Write-Host "1. Ouvrez App.jsx dans Visual Studio Code" -ForegroundColor White
    Write-Host "2. Consultez: GUIDE_MODIFICATION_APP_JSX.md" -ForegroundColor White
    Write-Host "3. Appliquez les modifications manuellement" -ForegroundColor White
    Write-Host ""
    
    # Vérifier la taille du fichier restauré
    $restoredSize = (Get-Item $targetFile).Length
    Write-Host "[INFO] Taille du fichier restauré: $([math]::Round($restoredSize/1024, 2)) KB" -ForegroundColor Gray
    
    if ($restoredSize -lt 10000) {
        Write-Host "[ATTENTION] Le fichier semble très petit, vérifiez son contenu !" -ForegroundColor Yellow
    }
    
} catch {
    Write-Host ""
    Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Red
    Write-Host "  ✗ ÉCHEC DE LA RESTAURATION" -ForegroundColor Red
    Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Red
    Write-Host ""
    Write-Host "[ERREUR] $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "UTILISEZ LA MÉTHODE MANUELLE:" -ForegroundColor Yellow
    Write-Host "1. Clic droit sur App.jsx dans l'Explorateur" -ForegroundColor White
    Write-Host "2. 'Restaurer les versions précédentes'" -ForegroundColor White
    Write-Host "3. Choisissez la version du $($selectedDate.ToString('dd/MM/yyyy'))" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Write-Host "Appuyez sur une touche pour fermer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
