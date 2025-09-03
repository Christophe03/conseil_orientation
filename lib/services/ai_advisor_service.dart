import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ai_message.dart';
import '../models/ai_conversation.dart';
import 'connectivity_service.dart';

class AIAdvisorService {
  static final AIAdvisorService _instance = AIAdvisorService._internal();
  factory AIAdvisorService() => _instance;
  AIAdvisorService._internal();

  // Configuration API
  static const String API_KEY = 'AIzaSyC3nD60E-YY9kSmAW5t9y0KMM9U-O3ATQY';
  static const String MODEL_NAME = 'gemini-2.0-flash-exp';
  static const String BASE_URL =
      'https://generativelanguage.googleapis.com/v1beta/models/$MODEL_NAME:generateContent';

  final ConnectivityService _connectivityService = ConnectivityService();

  // Données locales
  Map<String, dynamic>? _licenceData;
  Map<String, dynamic>? _seriesMailData;
  Map<String, dynamic>? _seriesData;

  /// Initialise le service et charge les données locales
  Future<void> initialize() async {
    await _loadLocalData();
  }

  /// Charge les données JSON locales
  Future<void> _loadLocalData() async {
    try {
      final licenceString = await rootBundle.loadString(
        'lib/data/licence.json',
      );
      _licenceData = json.decode(licenceString);

      final seriesMailString = await rootBundle.loadString(
        'lib/data/series_mail.json',
      );
      _seriesMailData = json.decode(seriesMailString);

      final seriesString = await rootBundle.loadString('lib/data/series.json');
      _seriesData = json.decode(seriesString);
    } catch (e) {
      print('Erreur lors du chargement des données locales: $e');
    }
  }

  /// Vérifie la connectivité Internet
  Future<bool> _checkInternetConnection() async {
    return await _connectivityService.hasInternetConnection();
  }

  /// Génère une réponse AI
  Future<AIMessage> generateResponse(
    String userMessage,
    AIConversation conversation,
  ) async {
    // Vérifier la connectivité Internet
    final hasInternet = await _checkInternetConnection();
    if (!hasInternet) {
      return AIMessage.error(
        error:
            'Veuillez vous connecter à Internet pour utiliser le conseiller AI.',
      );
    }

    try {
      // Construire le prompt avec le contexte
      final prompt = _buildPrompt(userMessage, conversation);

      // Appeler l'API Google AI
      final response = await _callGoogleAI(prompt);

      if (response != null) {
        return AIMessage.ai(content: response);
      } else {
        return AIMessage.error(
          error: 'Erreur lors de la génération de la réponse.',
        );
      }
    } catch (e) {
      return AIMessage.error(error: 'Erreur: $e');
    }
  }

  /// Construit le prompt optimisé pour le conseiller
  String _buildPrompt(String userMessage, AIConversation conversation) {
    final context = _buildContext();
    final conversationHistory = _buildConversationHistory(conversation);

    return '''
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
$context

HISTORIQUE DE LA CONVERSATION :
$conversationHistory

Question de l'utilisateur : $userMessage

Réponds de manière pédagogique et bienveillante :
''';
  }

  /// Construit le contexte avec les données locales
  String _buildContext() {
    String context = '';

    if (_licenceData != null) {
      context +=
          'Licences universitaires disponibles : ${_licenceData!.keys.join(', ')}\n';
    }

    if (_seriesMailData != null) {
      context +=
          'Séries du baccalauréat : ${_seriesMailData!.keys.join(', ')}\n';
    }

    if (_seriesData != null) {
      context +=
          'Informations sur les séries : ${_seriesData!.keys.join(', ')}\n';
    }

    return context;
  }

  /// Construit l'historique de la conversation
  String _buildConversationHistory(AIConversation conversation) {
    if (conversation.messages.isEmpty) return 'Aucun historique.';

    final recentMessages = conversation.messages.length > 6
        ? conversation.messages.sublist(conversation.messages.length - 6)
        : conversation.messages;
    return recentMessages
        .map((msg) {
          final role = msg.isUser ? 'Utilisateur' : 'Conseiller';
          return '$role : ${msg.content}';
        })
        .join('\n');
  }

  /// Appelle l'API Google AI
  Future<String?> _callGoogleAI(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse('$BASE_URL?key=$API_KEY'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'contents': [
            {
              'parts': [
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {
            'temperature': 0.7,
            'topK': 40,
            'topP': 0.95,
            'maxOutputTokens': 500,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final candidates = data['candidates'] as List?;

        if (candidates != null && candidates.isNotEmpty) {
          final content = candidates[0]['content'];
          final parts = content['parts'] as List?;

          if (parts != null && parts.isNotEmpty) {
            return parts[0]['text'] as String?;
          }
        }
      } else {
        print('Erreur API: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Erreur lors de l\'appel API: $e');
    }

    return null;
  }

  /// Sauvegarde une conversation
  Future<void> saveConversation(AIConversation conversation) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final conversations = prefs.getStringList('ai_conversations') ?? [];

      // Ajouter la nouvelle conversation
      conversations.add(json.encode(conversation.toJson()));

      // Garder seulement les 10 dernières conversations
      if (conversations.length > 10) {
        conversations.removeRange(0, conversations.length - 10);
      }

      await prefs.setStringList('ai_conversations', conversations);
    } catch (e) {
      print('Erreur lors de la sauvegarde: $e');
    }
  }

  /// Charge les conversations sauvegardées
  Future<List<AIConversation>> loadConversations() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final conversations = prefs.getStringList('ai_conversations') ?? [];

      return conversations
          .map((json) => AIConversation.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      print('Erreur lors du chargement: $e');
      return [];
    }
  }

  /// Supprime toutes les conversations
  Future<void> clearConversations() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('ai_conversations');
    } catch (e) {
      print('Erreur lors de la suppression: $e');
    }
  }
}
