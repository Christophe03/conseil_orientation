# 🚀 Scripts de Build et Déploiement

Ce dossier contient des scripts automatisés pour faciliter le processus de build et déploiement de l'application Conseil d'Orientation.

## 📁 Fichiers Disponibles

### 🔧 Scripts Windows
- **`build_and_deploy.bat`** - Script batch pour Windows CMD
- **`build_and_deploy.ps1`** - Script PowerShell avancé

### 📚 Documentation
- **`README.md`** - Ce fichier d'explication

## 🎯 Utilisation

### Script Batch (CMD)
```cmd
# Exécuter le script complet
scripts\build_and_deploy.bat

# Ou depuis la racine du projet
.\scripts\build_and_deploy.bat
```

### Script PowerShell
```powershell
# Exécuter le script complet
.\scripts\build_and_deploy.ps1

# Options disponibles
.\scripts\build_and_deploy.ps1 -SkipTests        # Ignorer les tests
.\scripts\build_and_deploy.ps1 -SkipAnalysis    # Ignorer l'analyse du code
.\scripts\build_and_deploy.ps1 -BuildOnly       # Build uniquement, pas de tests
```

## 🔄 Processus Automatisé

### 1. Vérification de Flutter
- ✅ Détection de Flutter dans le PATH
- ✅ Affichage de la version
- ❌ Arrêt si Flutter n'est pas disponible

### 2. Nettoyage du Projet
- 🧹 `flutter clean`
- 🗑️ Suppression des fichiers de build précédents

### 3. Récupération des Dépendances
- 📦 `flutter pub get`
- 🔄 Mise à jour des packages

### 4. Analyse du Code (Optionnelle)
- 🔍 `flutter analyze`
- ⚠️ Avertissements affichés mais n'arrêtent pas le build

### 5. Construction de l'APK Release
- 📱 `flutter build apk --release`
- ⏳ Processus long (plusieurs minutes)
- 🎯 APK optimisé pour la production

### 6. Construction de l'App Bundle
- 📦 `flutter build appbundle --release`
- ⏳ Processus long (plusieurs minutes)
- 🎯 Format recommandé pour Google Play Store

## 📊 Résultats

### Fichiers Générés
```
build/
├── app/
│   ├── outputs/
│   │   ├── flutter-apk/
│   │   │   ├── app-release.apk          # APK Release
│   │   │   └── app-release.apk.sha1     # Hash de vérification
│   │   └── bundle/
│   │       └── release/
│   │           └── app-release.aab      # App Bundle
```

### Tailles Typiques
- **APK Release** : ~58 MB
- **App Bundle** : ~51 MB
- **Économie** : ~7 MB (12% de réduction)

## 🛠️ Prérequis

### Système
- **Windows 10/11** (pour les scripts Windows)
- **PowerShell 5.1+** (pour le script PS1)
- **CMD** (pour le script batch)

### Flutter
- **Flutter SDK** installé et dans le PATH
- **Android SDK** configuré
- **Java JDK** installé

### Dépendances
- **Gradle** (inclus avec Flutter)
- **Android Build Tools** (inclus avec Flutter)

## 🚨 Dépannage

### Erreurs Courantes

#### Flutter non trouvé
```cmd
# Vérifier l'installation
flutter --version

# Ajouter au PATH si nécessaire
set PATH=%PATH%;C:\flutter\bin
```

#### Erreur de build
```cmd
# Nettoyer et réessayer
flutter clean
flutter pub get
flutter build apk --release
```

#### Problème de mémoire
```cmd
# Augmenter la mémoire Gradle
# Dans android/gradle.properties
org.gradle.jvmargs=-Xmx4096m
```

### Solutions

1. **Redémarrer** le terminal/IDE
2. **Vérifier** les variables d'environnement
3. **Mettre à jour** Flutter : `flutter upgrade`
4. **Nettoyer** le cache : `flutter clean`

## 📋 Checklist de Déploiement

### Avant le Build
- [ ] Code commité et testé
- [ ] Flutter à jour
- [ ] Dépendances à jour
- [ ] Tests passent

### Après le Build
- [ ] APK généré avec succès
- [ ] App Bundle généré avec succès
- [ ] Tailles des fichiers correctes
- [ ] Tests sur appareil de test

### Déploiement
- [ ] Validation sur appareil de test
- [ ] Upload sur Google Play Console (AAB)
- [ ] Distribution de l'APK si nécessaire
- [ ] Monitoring post-déploiement

## 🔮 Améliorations Futures

### Scripts
- **Support multi-plateformes** (Linux, macOS)
- **Intégration CI/CD** (GitHub Actions, GitLab CI)
- **Tests automatisés** avant build
- **Validation automatique** des fichiers

### Fonctionnalités
- **Build incrémental** pour développement
- **Profils de build** (dev, staging, prod)
- **Signing automatique** des APK
- **Upload automatique** sur stores

## 📞 Support

### Problèmes avec les Scripts
1. **Vérifier** les prérequis
2. **Consulter** ce README
3. **Vérifier** les logs d'erreur
4. **Créer une issue** sur GitHub

### Documentation
- [DEPLOYMENT_SUMMARY.md](../DEPLOYMENT_SUMMARY.md) - Guide de déploiement
- [README.md](../README.md) - Documentation principale
- [CHANGELOG.md](../CHANGELOG.md) - Historique des versions

---

**Dernière mise à jour** : 3 Septembre 2025  
**Version** : 1.0.0  
**Maintenu par** : Équipe Conseil d'Orientation
