import 'package:flutter/material.dart';
import 'dart:math';

class AdvisorScreen extends StatefulWidget {
  const AdvisorScreen({Key? key}) : super(key: key);

  @override
  State<AdvisorScreen> createState() => _AdvisorScreenState();
}

class _AdvisorScreenState extends State<AdvisorScreen> {
  final List<Map<String, String>> messages = [
    {
      'from': 'ia',
      'text':
          'Bonjour ! Je suis votre conseiller virtuel. Comment puis-je vous aider aujourd’hui ?',
    },
  ];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      messages.add({'from': 'user', 'text': text.trim()});
    });
    _controller.clear();
    Future.delayed(Duration(milliseconds: 500), () => iaReply(text));
  }

  void iaReply(String userText) {
    // Réponses simulées (à remplacer par une vraie IA plus tard)
    final List<String> exemples = [
      'Voici quelques domaines qui pourraient vous intéresser : Informatique, Santé, Commerce.',
      'Pour les bourses, consultez la section Bourses dans le menu !',
      'Vous pouvez trouver les établissements proches dans la section Établissements.',
      'Pour simuler votre parcours, essayez le Simulateur de parcours dans le menu.',
      'Merci pour votre question !',
      'Je peux vous aider à comparer des établissements ou à trouver des offres de stage.',
    ];
    String response;
    if (userText.toLowerCase().contains('bourse')) {
      response =
          'Pour les bourses, consultez la section Bourses dans le menu !';
    } else if (userText.toLowerCase().contains('domaine')) {
      response =
          'Voici quelques domaines qui pourraient vous intéresser : Informatique, Santé, Commerce.';
    } else if (userText.toLowerCase().contains('stage')) {
      response = 'Pour les offres de stage, allez dans la section Stages.';
    } else if (userText.toLowerCase().contains('établissement')) {
      response =
          'Vous pouvez trouver les établissements proches dans la section Établissements.';
    } else {
      response = exemples[Random().nextInt(exemples.length)];
    }
    setState(() {
      messages.add({'from': 'ia', 'text': response});
    });
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent + 80,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mon conseiller'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, i) {
                final msg = messages[i];
                final isUser = msg['from'] == 'user';
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(
                      color: isUser
                          ? Theme.of(context).primaryColor.withOpacity(0.8)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      msg['text'] ?? '',
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Écrivez votre question...',
                    ),
                    onSubmitted: sendMessage,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Theme.of(context).primaryColor),
                  onPressed: () => sendMessage(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
