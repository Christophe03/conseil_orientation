# Prompt Cursor - Conseiller AI Optimisé

## 🎯 Objectif
Créer un conseiller AI optimisé pour l'orientation scolaire et professionnelle, utilisant l'API Google AI avec le modèle 2.5 Flash, inspiré de l'interface mobile de Gemini.

## 🔑 Configuration API
```dart
// Clé API à utiliser
const String API_KEY = 'AIzaSyC3nD60E-YY9kSmAW5t9y0KMM9U-O3ATQY';
const String MODEL_NAME = 'gemini-2.0-flash-exp';
const String BASE_URL = 'https://generativelanguage.googleapis.com/v1beta/models/$MODEL_NAME:generateContent';
```

## 📱 Interface Utilisateur
- **Inspiration** : Interface mobile de Gemini
- **Charte graphique** : Respecter les thèmes existants de l'application
- **Responsive** : Adaptation mobile et desktop
- **Animations** : Utiliser flutter_animate pour les transitions
- **Loading states** : Indicateurs de chargement élégants

## 🧠 Logique du Conseiller

### 1. Vérification Internet
```dart
// AVANT toute requête API, vérifier la connectivité
Future<bool> checkInternetConnection() async {
  try {
    final result = await InternetAddress.lookup('google.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException catch (_) {
    return false;
  }
}
```

### 2. Gestion des Réponses
- **Avec Internet** : Réponse directe via API
- **Sans Internet** : Message "Veuillez vous connecter à Internet pour utiliser le conseiller AI"

### 3. Sources de Données
Le conseiller doit utiliser ces fichiers JSON :
- `lib/data/licence.json` - Données des licences
- `lib/data/series_mail.json` - Données des séries du bac
- `lib/data/series.json` - Données complémentaires des séries

## 🎓 Profil du Conseiller
- **Pédagogie** : Adapté aux enfants/adolescents
- **Langage** : Simple, encourageant, bienveillant
- **Expertise** : Orientation scolaire et professionnelle
- **Personnalité** : Patient, encourageant, rassurant

## 📋 Fonctionnalités Requises

### 1. Service AI (`lib/services/ai_advisor_service.dart`)
```dart
class AIAdvisorService {
  // Configuration API
  // Vérification Internet
  // Gestion des prompts
  // Traitement des réponses
  // Gestion des erreurs
}
```

### 2. Écran Principal (`lib/screens/ai_advisor_screen.dart`)
```dart
class AIAdvisorScreen extends StatefulWidget {
  // Interface inspirée de Gemini mobile
  // Chat interface
  // Input text avec suggestions
  // Historique des conversations
  // Indicateurs de statut
}
```

### 3. Modèles de Données
```dart
// lib/models/ai_conversation.dart
class AIConversation {
  String id;
  String userMessage;
  String aiResponse;
  DateTime timestamp;
  Map<String, dynamic> context;
}
```

## 🎨 Design et UX

### Thèmes
- Utiliser les thèmes existants de l'application
- Mode sombre/clair automatique
- Couleurs cohérentes avec la charte graphique

### Interface Chat
- Messages utilisateur à droite (bleu)
- Messages AI à gauche (gris clair)
- Bulles arrondies avec ombres subtiles
- Typing indicator pendant la génération

### Suggestions
- Boutons de suggestions rapides
- Questions fréquentes
- Thèmes d'orientation populaires

## 🔄 Évolution et Adaptation

### Apprentissage
- Sauvegarder les conversations dans SharedPreferences
- Analyser les questions fréquentes
- Adapter les réponses selon l'historique

### Optimisation Continue
- Feedback utilisateur (👍/👎)
- Amélioration des prompts
- Ajout de nouvelles données

## 📝 Prompts Optimisés

### Prompt Principal
```
Tu es un conseiller d'orientation scolaire et professionnelle spécialisé pour les jeunes. 
Tu dois être pédagogue, bienveillant et adapté aux enfants/adolescents.

CONTEXTE :
- Utilise les données des fichiers JSON fournis
- Réponds en français de manière simple et encourageante
- Sois patient et rassurant
- Donne des conseils pratiques et réalistes

RÈGLES :
- Maximum 3-4 phrases par réponse
- Utilise des exemples concrets
- Encourage l'exploration et la curiosité
- Évite le jargon technique
- Sois positif et motivant

DONNÉES DISPONIBLES :
- Licences universitaires
- Séries du baccalauréat
- Formations et métiers

Question de l'utilisateur : {user_question}
```

## 🛠️ Implémentation Technique

### Dépendances à Ajouter
```yaml
dependencies:
  connectivity_plus: ^5.0.2  # Vérification Internet
  shared_preferences: ^2.2.2  # Stockage conversations
  flutter_animate: ^4.5.0     # Animations
```

### Structure des Fichiers
```
lib/
├── services/
│   ├── ai_advisor_service.dart
│   └── connectivity_service.dart
├── screens/
│   └── ai_advisor_screen.dart
├── models/
│   ├── ai_conversation.dart
│   └── ai_message.dart
├── widgets/
│   ├── chat_message.dart
│   ├── typing_indicator.dart
│   └── suggestion_buttons.dart
└── data/
    ├── licence.json
    ├── series_mail.json
    └── series.json
```

## 🚀 Instructions pour Cursor

1. **Créer le service AI** avec la clé API fournie
2. **Implémenter l'interface** inspirée de Gemini mobile
3. **Intégrer la vérification Internet**
4. **Utiliser les données JSON** pour les réponses
5. **Respecter la charte graphique** existante
6. **Optimiser pour la pédagogie** et les jeunes
7. **Ajouter les animations** et transitions
8. **Implémenter le stockage** des conversations

## 🎯 Résultat Attendu
Un conseiller AI complet, pédagogique et adapté aux jeunes, avec une interface moderne inspirée de Gemini, qui utilise intelligemment les données locales et s'adapte aux besoins des utilisateurs.

---

**Note importante** : Toutes les réponses doivent être en français, adaptées aux jeunes, et utiliser les données des fichiers JSON fournis pour donner des conseils pertinents et précis.
