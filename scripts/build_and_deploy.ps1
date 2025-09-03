# 🚀 Script de Build et Deploiement - Conseil d'Orientation
# PowerShell Version

param(
    [switch]$SkipTests,
    [switch]$SkipAnalysis,
    [switch]$BuildOnly
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🚀 Build et Deploiement - Conseil d'Orientation" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Fonction pour afficher les étapes
function Write-Step {
    param([string]$Message, [int]$Step, [int]$Total)
    Write-Host "[$Step/$Total] $Message" -ForegroundColor Yellow
}

function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠️  $Message" -ForegroundColor Yellow
}

# Étape 1: Vérification de Flutter
Write-Step "Vérification de Flutter..." 1 6
try {
    $flutterVersion = flutter --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Flutter détecté"
        Write-Host "Version: $($flutterVersion | Select-Object -First 1)" -ForegroundColor Gray
    } else {
        throw "Flutter non disponible"
    }
} catch {
    Write-Error "Flutter n'est pas installé ou pas dans le PATH"
    Read-Host "Appuyez sur Entrée pour continuer..."
    exit 1
}

# Étape 2: Nettoyage du projet
Write-Host ""
Write-Step "Nettoyage du projet..." 2 6
try {
    flutter clean
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Projet nettoyé"
    } else {
        throw "Erreur lors du nettoyage"
    }
} catch {
    Write-Error "Erreur lors du nettoyage: $_"
    Read-Host "Appuyez sur Entrée pour continuer..."
    exit 1
}

# Étape 3: Récupération des dépendances
Write-Host ""
Write-Step "Récupération des dépendances..." 3 6
try {
    flutter pub get
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Dépendances récupérées"
    } else {
        throw "Erreur lors de la récupération des dépendances"
    }
} catch {
    Write-Error "Erreur lors de la récupération des dépendances: $_"
    Read-Host "Appuyez sur Entrée pour continuer..."
    exit 1
}

# Étape 4: Analyse du code (optionnelle)
if (-not $SkipAnalysis) {
    Write-Host ""
    Write-Step "Analyse du code..." 4 6
    try {
        flutter analyze
        if ($LASTEXITCODE -eq 0) {
            Write-Success "Code analysé sans erreurs"
        } else {
            Write-Warning "Avertissements détectés, mais le build continue..."
        }
    } catch {
        Write-Warning "Erreur lors de l'analyse: $_"
    }
}

# Étape 5: Construction de l'APK Release
Write-Host ""
Write-Step "Construction de l'APK Release..." 5 6
try {
    Write-Host "⏳ Construction en cours... (cela peut prendre plusieurs minutes)" -ForegroundColor Gray
    flutter build apk --release
    if ($LASTEXITCODE -eq 0) {
        Write-Success "APK Release construit"
    } else {
        throw "Erreur lors de la construction de l'APK"
    }
} catch {
    Write-Error "Erreur lors de la construction de l'APK: $_"
    Read-Host "Appuyez sur Entrée pour continuer..."
    exit 1
}

# Étape 6: Construction de l'App Bundle
Write-Host ""
Write-Step "Construction de l'App Bundle..." 6 6
try {
    Write-Host "⏳ Construction en cours... (cela peut prendre plusieurs minutes)" -ForegroundColor Gray
    flutter build appbundle --release
    if ($LASTEXITCODE -eq 0) {
        Write-Success "App Bundle construit"
    } else {
        throw "Erreur lors de la construction de l'App Bundle"
    }
} catch {
    Write-Error "Erreur lors de la construction de l'App Bundle: $_"
    Read-Host "Appuyez sur Entrée pour continuer..."
    exit 1
}

# Affichage des résultats
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "🎉 BUILD TERMINÉ AVEC SUCCÈS !" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Vérification des fichiers générés
$apkPath = "build\app\outputs\flutter-apk\app-release.apk"
$aabPath = "build\app\outputs\bundle\release\app-release.aab"

Write-Host "📱 Fichiers générés :" -ForegroundColor Cyan
Write-Host ""

if (Test-Path $apkPath) {
    $apkSize = (Get-Item $apkPath).Length
    $apkSizeMB = [math]::Round($apkSize / 1MB, 2)
    Write-Host "APK Release:" -ForegroundColor White
    Write-Host "  📄 $apkPath" -ForegroundColor Gray
    Write-Host "  📊 Taille: $apkSizeMB MB" -ForegroundColor Gray
    Write-Success "APK Release trouvé"
} else {
    Write-Error "APK Release manquant"
}

Write-Host ""

if (Test-Path $aabPath) {
    $aabSize = (Get-Item $aabPath).Length
    $aabSizeMB = [math]::Round($aabSize / 1MB, 2)
    Write-Host "App Bundle:" -ForegroundColor White
    Write-Host "  📦 $aabPath" -ForegroundColor Gray
    Write-Host "  📊 Taille: $aabSizeMB MB" -ForegroundColor Gray
    Write-Success "App Bundle trouvé"
} else {
    Write-Error "App Bundle manquant"
}

Write-Host ""
Write-Host "📋 Prochaines étapes :" -ForegroundColor Cyan
Write-Host "  1. Tester l'APK sur un appareil de test" -ForegroundColor White
Write-Host "  2. Valider toutes les fonctionnalités" -ForegroundColor White
Write-Host "  3. Déployer sur Google Play Store (AAB)" -ForegroundColor White
Write-Host "  4. Distribuer l'APK si nécessaire" -ForegroundColor White
Write-Host ""
Write-Host "📚 Documentation: DEPLOYMENT_SUMMARY.md" -ForegroundColor Gray
Write-Host ""
Write-Host "========================================" -ForegroundColor Green

# Tests optionnels
if (-not $SkipTests -and -not $BuildOnly) {
    Write-Host ""
    Write-Host "🧪 Voulez-vous lancer des tests ? (O/N)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "O" -or $response -eq "o") {
        Write-Host "Lancement des tests..." -ForegroundColor Cyan
        flutter test
    }
}

Read-Host "Appuyez sur Entrée pour continuer..."
