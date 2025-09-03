import 'package:flutter/material.dart';
import 'dart:async';

/// Exemple d'écran de chat avec l'IA pour l'application Conseil d'Orientation
///
/// Cet exemple montre comment créer une interface de chat moderne avec :
/// - Messages en temps réel
/// - Animations de typing
/// - Indicateurs de chargement
/// - Interface utilisateur intuitive
/// - Gestion des états de conversation
class ExampleAIChatScreen extends StatefulWidget {
  const ExampleAIChatScreen({Key? key}) : super(key: key);

  @override
  State<ExampleAIChatScreen> createState() => _ExampleAIChatScreenState();
}

class _ExampleAIChatScreenState extends State<ExampleAIChatScreen>
    with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  bool _isLoading = false;

  late AnimationController _typingAnimationController;
  late AnimationController _loadingAnimationController;
  late Animation<double> _typingAnimation;
  late Animation<double> _loadingAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _addWelcomeMessage();
  }

  void _initializeAnimations() {
    _typingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _typingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _typingAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _loadingAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _loadingAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text:
            "Bonjour ! Je suis votre assistant IA pour l'orientation. Comment puis-je vous aider aujourd'hui ?",
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _typingAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.purple.shade100,
              child: Icon(Icons.psychology, color: Colors.purple.shade700),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Assistant IA', style: TextStyle(fontSize: 18)),
                Text(
                  'En ligne',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.purple.shade600,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              _showChatOptions();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _buildChatList()),
          _buildTypingIndicator(),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return _buildMessageBubble(message);
      },
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    final isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.purple.shade100,
              child: Icon(
                Icons.psychology,
                size: 16,
                color: Colors.purple.shade700,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? Colors.purple.shade600 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: isUser ? Colors.white : Colors.black87,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTimestamp(message.timestamp),
                    style: TextStyle(
                      color: isUser ? Colors.white70 : Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.purple.shade100,
              child: Icon(
                Icons.person,
                size: 16,
                color: Colors.purple.shade700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    if (!_isTyping) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.purple.shade100,
            child: Icon(
              Icons.psychology,
              size: 16,
              color: Colors.purple.shade700,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTypingDots(),
                const SizedBox(width: 8),
                const Text(
                  'Assistant IA tape...',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDots() {
    return AnimatedBuilder(
      animation: _typingAnimation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final animationValue = (_typingAnimation.value + delay) % 1.0;

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.purple.shade400,
                shape: BoxShape.circle,
              ),
              child: Opacity(
                opacity: animationValue,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.purple.shade400,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: _messageController,
                decoration: const InputDecoration(
                  hintText: 'Tapez votre message...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.purple.shade600,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: _isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.send, color: Colors.white),
              onPressed: _isLoading ? null : _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isEmpty || _isLoading) return;

    // Ajouter le message utilisateur
    _messages.add(
      ChatMessage(text: message, isUser: true, timestamp: DateTime.now()),
    );

    _messageController.clear();
    _scrollToBottom();

    // Simuler la réponse de l'IA
    _simulateAIResponse(message);
  }

  void _simulateAIResponse(String userMessage) {
    setState(() {
      _isTyping = true;
      _isLoading = true;
    });

    _typingAnimationController.repeat();

    // Simuler le délai de réponse
    Timer(const Duration(seconds: 2), () {
      _typingAnimationController.stop();

      setState(() {
        _isTyping = false;
      });

      // Générer une réponse basée sur le message utilisateur
      final response = _generateAIResponse(userMessage);

      _messages.add(
        ChatMessage(text: response, isUser: false, timestamp: DateTime.now()),
      );

      setState(() {
        _isLoading = false;
      });

      _scrollToBottom();
    });
  }

  String _generateAIResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('informatique') ||
        lowerMessage.contains('programmation')) {
      return "L'informatique est un excellent choix ! Voici quelques formations populaires :\n\n• Licence Informatique\n• DUT Informatique\n• École d'ingénieur en informatique\n\nAvez-vous déjà de l'expérience en programmation ?";
    } else if (lowerMessage.contains('médecine') ||
        lowerMessage.contains('santé')) {
      return "La médecine est un domaine passionnant ! Voici les étapes principales :\n\n• PACES (Première Année Commune aux Études de Santé)\n• Médecine générale ou spécialisée\n• Internat\n\nÊtes-vous prêt pour un parcours exigeant ?";
    } else if (lowerMessage.contains('bourse') ||
        lowerMessage.contains('financement')) {
      return "Je peux vous aider à trouver des bourses ! Voici quelques options :\n\n• Bourses d'État\n• Bourses universitaires\n• Bourses privées\n• Prêts étudiants\n\nQuel est votre niveau d'études actuel ?";
    } else if (lowerMessage.contains('orientation') ||
        lowerMessage.contains('conseil')) {
      return "Je suis là pour vous accompagner dans votre orientation ! Pour mieux vous conseiller, pouvez-vous me dire :\n\n• Vos centres d'intérêt\n• Vos matières préférées\n• Votre niveau d'études\n• Vos objectifs professionnels";
    } else {
      return "Merci pour votre message ! Je suis votre assistant IA spécialisé dans l'orientation. Je peux vous aider avec :\n\n• Le choix de filières d'études\n• Les formations disponibles\n• Les bourses et financements\n• Les débouchés professionnels\n\nQue souhaitez-vous explorer en premier ?";
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours} h';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  void _showChatOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Historique des conversations'),
              onTap: () {
                Navigator.pop(context);
                // Action pour l'historique
              },
            ),
            ListTile(
              leading: const Icon(Icons.download),
              title: const Text('Exporter la conversation'),
              onTap: () {
                Navigator.pop(context);
                // Action pour l'export
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('Effacer la conversation'),
              onTap: () {
                Navigator.pop(context);
                _clearConversation();
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Paramètres de l\'assistant'),
              onTap: () {
                Navigator.pop(context);
                // Action pour les paramètres
              },
            ),
          ],
        ),
      ),
    );
  }

  void _clearConversation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Effacer la conversation'),
        content: const Text(
          'Êtes-vous sûr de vouloir effacer toute la conversation ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _messages.clear();
                _addWelcomeMessage();
              });
            },
            child: const Text('Effacer'),
          ),
        ],
      ),
    );
  }
}

/// Modèle pour représenter un message de chat
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
