@echo off
echo ========================================
echo 🚀 Build et Deploiement - Conseil d'Orientation
echo ========================================
echo.

:: Vérifier que Flutter est installé
echo [1/6] Vérification de Flutter...
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Flutter n'est pas installé ou pas dans le PATH
    pause
    exit /b 1
)
echo ✅ Flutter détecté

:: Nettoyer le projet
echo.
echo [2/6] Nettoyage du projet...
flutter clean
if %errorlevel% neq 0 (
    echo ❌ Erreur lors du nettoyage
    pause
    exit /b 1
)
echo ✅ Projet nettoyé

:: Récupérer les dépendances
echo.
echo [3/6] Récupération des dépendances...
flutter pub get
if %errorlevel% neq 0 (
    echo ❌ Erreur lors de la récupération des dépendances
    pause
    exit /b 1
)
echo ✅ Dépendances récupérées

:: Analyser le code
echo.
echo [4/6] Analyse du code...
flutter analyze
if %errorlevel% neq 0 (
    echo ⚠️  Avertissements détectés, mais le build continue...
) else (
    echo ✅ Code analysé sans erreurs
)

:: Construire l'APK Release
echo.
echo [5/6] Construction de l'APK Release...
flutter build apk --release
if %errorlevel% neq 0 (
    echo ❌ Erreur lors de la construction de l'APK
    pause
    exit /b 1
)
echo ✅ APK Release construit

:: Construire l'App Bundle
echo.
echo [6/6] Construction de l'App Bundle...
flutter build appbundle --release
if %errorlevel% neq 0 (
    echo ❌ Erreur lors de la construction de l'App Bundle
    pause
    exit /b 1
)
echo ✅ App Bundle construit

:: Afficher les résultats
echo.
echo ========================================
echo 🎉 BUILD TERMINÉ AVEC SUCCÈS !
echo ========================================
echo.
echo 📱 Fichiers générés :
echo.
echo APK Release:
echo   📄 build\app\outputs\flutter-apk\app-release.apk
echo   📊 Taille: %~z1 bytes
echo.
echo App Bundle:
echo   📦 build\app\outputs\bundle\release\app-release.aab
echo   📊 Taille: %~z1 bytes
echo.
echo 🔍 Vérification des fichiers...
if exist "build\app\outputs\flutter-apk\app-release.apk" (
    echo ✅ APK Release trouvé
) else (
    echo ❌ APK Release manquant
)

if exist "build\app\outputs\bundle\release\app-release.aab" (
    echo ✅ App Bundle trouvé
) else (
    echo ❌ App Bundle manquant
)

echo.
echo 📋 Prochaines étapes :
echo   1. Tester l'APK sur un appareil de test
echo   2. Valider toutes les fonctionnalités
echo   3. Déployer sur Google Play Store (AAB)
echo   4. Distribuer l'APK si nécessaire
echo.
echo 📚 Documentation: DEPLOYMENT_SUMMARY.md
echo.
echo ========================================
pause
