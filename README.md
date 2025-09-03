# 🎓 Conseil d'Orientation - Application Mobile

[![Flutter](https://img.shields.io/badge/Flutter-3.8.1-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.8.1-blue.svg)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📱 À Propos

**Conseil d'Orientation** est une application mobile innovante développée en Flutter qui accompagne les étudiants dans leur parcours d'orientation académique et professionnelle. L'application combine intelligence artificielle, données éducatives et interface intuitive pour offrir une expérience personnalisée.

## ✨ Fonctionnalités Principales

### 🎯 Orientation Personnalisée
- **Assistant IA Intelligent** : Conseils personnalisés basés sur le profil de l'étudiant
- **Évaluation des Compétences** : Tests interactifs pour identifier les forces et intérêts
- **Recommandations Ciblées** : Suggestions de formations et métiers adaptées

### 💰 Gestion des Bourses
- **Base de Données Complète** : Plus de 1000 bourses d'études
- **Recherche Avancée** : Filtres par domaine, niveau, pays, montant
- **Notifications** : Alertes pour les nouvelles opportunités
- **Suivi des Candidatures** : Gestion des demandes de bourses

### 📚 Ressources Éducatives
- **Domaines d'Études** : Exploration détaillée des filières
- **Métiers et Carrières** : Informations sur les débouchés professionnels avec design optimisé
- **Conseils Pratiques** : Guides pour la réussite académique

### 🎨 Interface Moderne
- **Design Responsive** : Adaptation à tous les écrans
- **Mode Sombre/Clair** : Choix de thème personnalisé
- **Animations Fluides** : Expérience utilisateur optimisée
- **Accessibilité** : Interface adaptée aux besoins spécifiques
- **Design des Débouchés** : Liste fluide et non-cliquable avec retour à la ligne automatique

## 🚀 Installation et Démarrage

### Prérequis
- Flutter SDK 3.8.1 ou supérieur
- Dart 3.8.1 ou supérieur
- Android Studio / VS Code
- Émulateur Android ou appareil physique

### Installation

1. **Cloner le repository**
   ```bash
   git clone https://github.com/votre-username/conseil_orientation.git
   cd conseil_orientation
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer les variables d'environnement**
   ```bash
   # Créer le fichier .env à la racine du projet
   cp .env.example .env
   # Éditer le fichier .env avec vos clés API
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📁 Structure du Projet

```
conseil_orientation/
├── lib/
│   ├── screens/                  # Écrans de l'application
│   │   ├── home_screen.dart     # Écran d'accueil
│   │   ├── ai_chat_screen.dart  # Assistant IA
│   │   ├── scholarships_screen.dart # Gestion des bourses
│   │   └── profile_screen.dart  # Profil utilisateur
│   ├── services/                 # Services et API
│   │   ├── ai_service.dart      # Service IA
│   │   ├── api_service.dart     # Service API
│   │   └── storage_service.dart # Service de stockage
│   ├── models/                   # Modèles de données
│   ├── widgets/                  # Widgets réutilisables
│   ├── guides/                   # Documentation
│   └── main.dart                 # Point d'entrée
├── assets/                       # Ressources
│   ├── images/                   # Images et logos
│   ├── icons/                    # Icônes de l'application
│   └── data/                     # Données JSON
├── test/                         # Tests automatisés
└── pubspec.yaml                  # Configuration Flutter
```

## 🛠️ Technologies Utilisées

### Frontend
- **Flutter 3.8.1** - Framework de développement mobile
- **Dart 3.8.1** - Langage de programmation
- **Provider 6.1.2** - Gestion d'état
- **Material Design** - Interface utilisateur

### Animations et UI
- **Flutter Animate 4.5.0** - Animations avancées
- **Lottie 3.1.0** - Animations vectorielles
- **Shimmer Animation 2.1.0** - Effets de chargement
- **Rive 0.13.0** - Animations interactives

### Services et Données
- **HTTP 1.1.0** - Requêtes API
- **Shared Preferences 2.2.2** - Stockage local
- **Path Provider 2.1.1** - Gestion des chemins
- **Connectivity Plus 5.0.2** - Détection de connectivité

### Utilitaires
- **URL Launcher 6.2.6** - Ouverture de liens
- **Share Plus 7.2.1** - Partage de contenu
- **PDF 3.10.7** - Génération de PDF
- **Cached Network Image 3.3.1** - Cache d'images

## 📖 Documentation

### Guides Utilisateur
- **[Guide Utilisateur](./lib/guides/USER_GUIDE.md)** - Guide complet pour les utilisateurs finaux
- **[Guide d'Administration](./lib/guides/ADMIN_GUIDE.md)** - Guide pour les administrateurs
- **[Guide de Design](./lib/guides/DESIGN_CARTOGRAPHY.md)** - Documentation du design system

### Documentation Technique
- **[Exemples de Code](./lib/examples/README.md)** - Exemples d'implémentation
- **[Guide des Statistiques](./ADMIN_STATISTICS_GUIDE.md)** - Gestion des statistiques
- **[Guide de Design Admin](./ADMIN_DESIGN_GUIDE.md)** - Design pour l'administration

## 🤝 Contribution

Nous accueillons les contributions ! Voici comment vous pouvez contribuer :

1. **Fork** le projet
2. **Créez** une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Commitez** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Poussez** vers la branche (`git push origin feature/AmazingFeature`)
5. **Ouvrez** une Pull Request

### Standards de Code
- Suivez les conventions Dart/Flutter
- Ajoutez des tests pour les nouvelles fonctionnalités
- Documentez les nouvelles APIs
- Respectez le style de code existant

## 📊 Tests

```bash
# Lancer tous les tests
flutter test

# Lancer les tests avec couverture
flutter test --coverage

# Générer un rapport de couverture
genhtml coverage/lcov.info -o coverage/html
```

## 🚀 Déploiement

### Scripts Automatisés
Nous avons créé des scripts pour automatiser le processus de build et déploiement :

#### Windows
```bash
# Script batch (CMD)
scripts\build_and_deploy.bat

# Script PowerShell (recommandé)
.\scripts\build_and_deploy.ps1
```

#### Options PowerShell
```powershell
# Build uniquement, pas de tests
.\scripts\build_and_deploy.ps1 -BuildOnly

# Ignorer l'analyse du code
.\scripts\build_and_deploy.ps1 -SkipAnalysis

# Ignorer les tests
.\scripts\build_and_deploy.ps1 -SkipTests
```

### Build Manuel
```bash
# Build APK Release
flutter build apk --release

# Build App Bundle (recommandé pour Play Store)
flutter build appbundle --release
```

### Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Build iOS
flutter build ios --release
```

### Web
```bash
# Build Web
flutter build web --release
```

## 📱 Captures d'Écran

> *Captures d'écran de l'application à ajouter ici*

## 🔧 Configuration

### Variables d'Environnement
Créez un fichier `.env` à la racine du projet :

```env
# API Configuration
API_BASE_URL=https://api.conseil-orientation.com
API_KEY=your_api_key_here

# AI Service
AI_SERVICE_URL=https://ai.conseil-orientation.com
AI_API_KEY=your_ai_api_key_here

# Analytics
ANALYTICS_KEY=your_analytics_key_here
```

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👥 Équipe

- **Développeur Principal** - [Votre Nom](mailto:votre.email@example.com)
- **Designer UI/UX** - [Nom du Designer](mailto:designer@example.com)
- **Expert IA** - [Nom de l'Expert](mailto:expert@example.com)

## 📞 Support

- **Email** : support@conseil-orientation.com
- **Documentation** : [docs.conseil-orientation.com](https://docs.conseil-orientation.com)
- **Issues** : [GitHub Issues](https://github.com/votre-username/conseil_orientation/issues)

## 🙏 Remerciements

- **Flutter Team** pour l'excellent framework
- **Material Design** pour les composants UI
- **Communauté Flutter** pour le support et les contributions
- **Utilisateurs** pour les retours et suggestions

---

**Conseil d'Orientation** - Votre compagnon pour un avenir brillant ! 🎓✨
