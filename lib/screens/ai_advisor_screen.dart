import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/ai_message.dart';
import '../models/ai_conversation.dart';
import '../services/ai_advisor_service.dart';
import '../widgets/chat_message.dart';
import '../widgets/suggestion_buttons.dart';
import '../widgets/custom_app_bar.dart';

class AIAdvisorScreen extends StatefulWidget {
  const AIAdvisorScreen({super.key});

  @override
  State<AIAdvisorScreen> createState() => _AIAdvisorScreenState();
}

class _AIAdvisorScreenState extends State<AIAdvisorScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AIAdvisorService _aiService = AIAdvisorService();

  AIConversation _conversation = AIConversation.create();
  bool _isLoading = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeService();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _initializeService() async {
    try {
      await _aiService.initialize();
      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      print('Erreur d\'initialisation: $e');
    }
  }

  void _sendMessage(String message) async {
    if (message.trim().isEmpty || _isLoading) return;

    final userMessage = AIMessage.user(content: message.trim());

    setState(() {
      _conversation = _conversation.addMessage(userMessage);
      _isLoading = true;
    });

    _messageController.clear();
    _scrollToBottom();

    // Ajouter un message de chargement
    final loadingMessage = AIMessage.loading();
    setState(() {
      _conversation = _conversation.addMessage(loadingMessage);
    });

    try {
      final aiResponse = await _aiService.generateResponse(
        message.trim(),
        _conversation,
      );

      // Remplacer le message de chargement par la réponse
      setState(() {
        final messages = List<AIMessage>.from(_conversation.messages);
        messages[messages.length - 1] = aiResponse;
        _conversation = AIConversation(
          id: _conversation.id,
          messages: messages,
          createdAt: _conversation.createdAt,
          lastUpdated: DateTime.now(),
          context: _conversation.context,
        );
        _isLoading = false;
      });

      // Sauvegarder la conversation
      await _aiService.saveConversation(_conversation);

      _scrollToBottom();
    } catch (e) {
      setState(() {
        final messages = List<AIMessage>.from(_conversation.messages);
        messages[messages.length - 1] = AIMessage.error(
          error: 'Erreur lors de la génération de la réponse.',
        );
        _conversation = AIConversation(
          id: _conversation.id,
          messages: messages,
          createdAt: _conversation.createdAt,
          lastUpdated: DateTime.now(),
          context: _conversation.context,
        );
        _isLoading = false;
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
    });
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
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _conversation = AIConversation.create();
              });
            },
            child: const Text('Effacer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: CustomAppBar(
        title: 'Conseiller AI',
        showTitle: true,
        centerTitle: true,
        actions: [
          if (_conversation.hasMessages)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Effacer la conversation',
              onPressed: _clearConversation,
            ),
        ],
      ),
      body: Column(
        children: [
          // Zone de chat
          Expanded(
            child: _isInitialized ? _buildChatArea() : _buildLoadingArea(),
          ),

          // Suggestions (seulement si pas de messages)
          if (_conversation.isEmpty)
            SuggestionButtons(
              suggestions: DefaultSuggestions.suggestions,
              onSuggestionSelected: _sendMessage,
            ),

          // Zone de saisie
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildChatArea() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: _conversation.messages.length,
      itemBuilder: (context, index) {
        final message = _conversation.messages[index];
        final isLastMessage = index == _conversation.messages.length - 1;

        return ChatMessage(message: message, isLastMessage: isLastMessage);
      },
    );
  }

  Widget _buildLoadingArea() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Initialisation du conseiller...',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Container(
      padding: EdgeInsets.all(isWide ? 24 : 16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: isWide ? 600 : double.infinity,
                ),
                child: TextField(
                  controller: _messageController,
                  enabled: !_isLoading && _isInitialized,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: _isLoading
                        ? 'Le conseiller réfléchit...'
                        : 'Posez votre question...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: colorScheme.primary,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    suffixIcon: _isLoading
                        ? Padding(
                            padding: const EdgeInsets.all(12),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  colorScheme.primary,
                                ),
                              ),
                            ),
                          )
                        : null,
                  ),
                  onSubmitted: _sendMessage,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: IconButton(
                onPressed: _isLoading || !_isInitialized
                    ? null
                    : () => _sendMessage(_messageController.text),
                icon: Icon(Icons.send, color: colorScheme.onPrimary),
                tooltip: 'Envoyer',
              ),
            ),
          ],
        ),
      ),
    ).animate().slideY(
      begin: 1,
      end: 0,
      duration: 300.ms,
      curve: Curves.easeOutCubic,
    );
  }
}

