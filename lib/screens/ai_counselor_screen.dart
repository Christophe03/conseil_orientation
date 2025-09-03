import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../widgets/custom_app_bar.dart';

class AICounselorScreen extends StatefulWidget {
  const AICounselorScreen({Key? key}) : super(key: key);

  @override
  State<AICounselorScreen> createState() => _AICounselorScreenState();
}

class _AICounselorScreenState extends State<AICounselorScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<ChatMessage> _messages = [];
  bool _isTyping = false;

  // Données JSON
  List<Map<String, dynamic>> _seriesMali = [];
  List<Map<String, dynamic>> _series = [];
  List<Map<String, dynamic>> _licences = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final String seriesMaliResponse = await rootBundle.loadString(
        'lib/data/series_mali.json',
      );
      final String seriesResponse = await rootBundle.loadString(
        'lib/data/series.json',
      );
      final String licencesResponse = await rootBundle.loadString(
        'lib/data/licence.json',
      );

      setState(() {
        _seriesMali = List<Map<String, dynamic>>.from(
          json.decode(seriesMaliResponse),
        );
        _series = List<Map<String, dynamic>>.from(json.decode(seriesResponse));
        _licences = List<Map<String, dynamic>>.from(
          json.decode(licencesResponse),
        );
      });
    } catch (e) {
      print('Erreur lors du chargement des données: $e');
    }
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text:
            '''Bonjour 👋, je suis **Toumany Diarra**, expert en conseil d'orientation académique et professionnel.

Je suis là pour t'accompagner avec bienveillance dans tes choix scolaires et universitaires au Mali.

🎯 **Comment puis-je t'aider ?**
- Tu peux me parler de ta série (TSEXP, TSECO, TSS, etc.)
- Me poser des questions sur les licences et débouchés
- Demander des conseils d'orientation personnalisés

N'hésite pas à me poser tes questions ! 🚀''',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final userMessage = _messageController.text.trim();
    _messageController.clear();

    setState(() {
      _messages.add(
        ChatMessage(text: userMessage, isUser: true, timestamp: DateTime.now()),
      );
      _isTyping = true;
    });

    _scrollToBottom();

    Future.delayed(Duration(seconds: 2), () {
      _generateAIResponse(userMessage);
    });
  }

  void _generateAIResponse(String userMessage) {
    final response = _processUserMessage(userMessage);

    setState(() {
      _messages.add(
        ChatMessage(text: response, isUser: false, timestamp: DateTime.now()),
      );
      _isTyping = false;
    });

    _scrollToBottom();
  }

  String _processUserMessage(String message) {
    final lowerMessage = message.toLowerCase();

    // Identifier le profil de l'utilisateur
    String userProfile = 'élève';
    if (lowerMessage.contains('parent') ||
        lowerMessage.contains('mon fils') ||
        lowerMessage.contains('ma fille') ||
        lowerMessage.contains('mon enfant')) {
      userProfile = 'parent';
    } else if (lowerMessage.contains('étudiant') ||
        lowerMessage.contains('étudiante') ||
        lowerMessage.contains('université') ||
        lowerMessage.contains('fac') ||
        lowerMessage.contains('licence')) {
      userProfile = 'étudiant';
    }

    // Identifier la série mentionnée
    String? serieMentionnee = _findSerieInMessage(lowerMessage);

    // Détecter les questions spécifiques
    if (serieMentionnee != null) {
      return _generateSerieResponse(serieMentionnee, userProfile, lowerMessage);
    }

    if (lowerMessage.contains('licence') ||
        lowerMessage.contains('formation')) {
      return _generateLicenceResponse(lowerMessage, userProfile);
    }

    if (lowerMessage.contains('débouché') ||
        lowerMessage.contains('métier') ||
        lowerMessage.contains('travail')) {
      return _generateDeboucheResponse(lowerMessage, userProfile);
    }

    if (lowerMessage.contains('condition') ||
        lowerMessage.contains('accès') ||
        lowerMessage.contains('admission')) {
      return _generateConditionResponse(lowerMessage, userProfile);
    }

    if (lowerMessage.contains('université') ||
        lowerMessage.contains('faculté') ||
        lowerMessage.contains('établissement')) {
      return _generateUniversiteResponse(lowerMessage, userProfile);
    }

    if (lowerMessage.contains('bonjour') ||
        lowerMessage.contains('salut') ||
        lowerMessage.contains('hello')) {
      return '''Bonjour 👋 ! Je suis ravi de t'accompagner dans ton orientation.

Comment puis-je t'aider aujourd'hui ? Tu peux me parler de ta série, de tes projets d'études ou de tes questions sur l'orientation ! 🎓''';
    }

    if (lowerMessage.contains('aide') ||
        lowerMessage.contains('comment') ||
        lowerMessage.contains('que faire')) {
      return '''🎯 **Comment puis-je t'aider ?**

📘 **Tu peux me demander :**
- Des informations sur ta série (TSEXP, TSECO, TSS, etc.)
- Les licences possibles après ton bac
- Les débouchés professionnels
- Les conditions d'accès aux formations
- Les universités et facultés disponibles
- Des conseils d'orientation personnalisés

💡 **Exemples de questions :**
• "Je suis en TSEXP, que puis-je faire après mon bac ?"
• "Quelles sont les conditions pour la licence en informatique ?"
• "Quels débouchés pour la série TSECO ?"
• "Quelles universités proposent la médecine ?"

N'hésite pas à me poser tes questions ! 🚀''';
    }

    if (lowerMessage.contains('math') ||
        lowerMessage.contains('sciences') ||
        lowerMessage.contains('français') ||
        lowerMessage.contains('histoire') ||
        lowerMessage.contains('anglais') ||
        lowerMessage.contains('philosophie')) {
      return _generateMatiereResponse(lowerMessage, userProfile);
    }

    return '''Merci pour ta question ! 🤔

Pour te donner une réponse précise et personnalisée, peux-tu me dire :
- Dans quelle série tu es (TSEXP, TSECO, TSS, etc.) ?
- Quelles sont tes matières préférées ?
- Quels sont tes projets d'études ?
- As-tu des questions spécifiques sur les licences ou débouchés ?

Cela m'aidera à mieux t'orienter ! 📚''';
  }

  String? _findSerieInMessage(String lowerMessage) {
    // Chercher d'abord dans series.json
    for (var serie in _series) {
      String abre = serie['abre']?.toString().toLowerCase() ?? '';
      String nom = serie['nom']?.toString().toLowerCase() ?? '';

      if (lowerMessage.contains(abre) || lowerMessage.contains(nom)) {
        return serie['abre'];
      }
    }

    // Si pas trouvé, chercher dans series_mali.json
    for (var serie in _seriesMali) {
      String nomSerie = serie['nom']?.toString().toLowerCase() ?? '';

      if (lowerMessage.contains(nomSerie)) {
        String nomComplet = serie['nom'].toString();
        if (nomComplet.contains('/')) {
          return nomComplet.split('/').last.trim();
        } else {
          return nomComplet;
        }
      }
    }

    return null;
  }

  String _generateSerieResponse(
    String serie,
    String userProfile,
    String message,
  ) {
    // Trouver les informations de la série
    Map<String, dynamic> serieInfo = {};
    for (var s in _series) {
      if (s['abre'] == serie) {
        serieInfo = s;
        break;
      }
    }

    // Trouver les formations disponibles
    Map<String, dynamic> serieMaliInfo = {};
    for (var s in _seriesMali) {
      String nomSerie = s['nom']?.toString() ?? '';
      if (nomSerie.contains(serie) ||
          nomSerie.contains('/$serie') ||
          nomSerie.contains('$serie/')) {
        serieMaliInfo = s;
        break;
      }
    }

    String ton = userProfile == 'parent'
        ? 'Votre enfant'
        : userProfile == 'étudiant'
        ? 'Vous'
        : 'Tu';

    String response =
        '''Bonjour 👋, je suis **Toumany Diarra**, expert en conseil d'orientation, et je suis ravi de t'accompagner dans tes choix.

🎯 **La série $serie** - ${serieInfo['nom'] ?? 'Série scientifique'}

📘 **Compétences développées :**
${serieInfo['description'] ?? 'Cette série développe des compétences solides en sciences et mathématiques.'}

📈 **Avantages :**
${serieInfo['avantage'] ?? 'Ouvre la voie à de nombreuses formations universitaires et professionnelles.'}

🎓 **Formations disponibles au Mali :**
''';

    if (serieMaliInfo.isNotEmpty && serieMaliInfo['universite'] != null) {
      List<dynamic> universites = serieMaliInfo['universite'];

      for (var universite in universites.take(3)) {
        response += '\n**${universite['nom']}**\n';

        if (universite['fac'] != null) {
          for (var faculte in universite['fac']) {
            response += '• **${faculte['nom']}** (${faculte['abre']})\n';
            response +=
                '  - **Conditions :** ${faculte['condition'] ?? 'Bac requis'}\n';
            response += '  - **Frais :** ${faculte['frais'] ?? 'À préciser'}\n';

            if (faculte['licence'] != null) {
              response += '  - **Licences disponibles :**\n';
              for (var licence in faculte['licence'].take(5)) {
                response += '    * **${licence['nom']}**\n';
                if (licence['debouche'] != null &&
                    licence['debouche'].isNotEmpty) {
                  response +=
                      '      Débouchés : ${licence['debouche'].join(', ')}\n';
                }
              }
            }
            response += '\n';
          }
        }
      }
    } else {
      response += '\n**Formations générales disponibles :**\n';
      int count = 0;
      for (var serie in _seriesMali.take(2)) {
        if (serie['universite'] != null) {
          for (var universite in serie['universite']) {
            if (count >= 3) break;
            response += '• **${universite['nom']}**\n';
            count++;
          }
        }
      }
      response +=
          '\nPour des informations détaillées sur les formations spécifiques, pose-moi des questions plus précises !';
    }

    response +=
        '''
🌟 **Mon conseil :**
Choisis une filière qui correspond à tes passions et à tes matières préférées. ${ton} as déjà une belle base, le reste dépend de tes motivations et de ta détermination ! 🚀

💡 **Pour plus de détails, tu peux me demander :**
• Les conditions d'accès spécifiques
• Les débouchés professionnels
• Les frais d'inscription
• Les universités qui proposent cette formation''';

    return response;
  }

  String _getEmojiForDomain(String domaine) {
    switch (domaine.toLowerCase()) {
      case 'informatique':
        return '💻';
      case 'biologie':
        return '🧬';
      case 'médecine':
        return '🩺';
      case 'génie civil':
        return '🏗';
      case 'économie':
        return '📊';
      case 'droit':
        return '⚖️';
      case 'lettres':
        return '📚';
      case 'langues':
        return '🌍';
      default:
        return '🎓';
    }
  }

  String _generateLicenceResponse(String message, String userProfile) {
    List<Map<String, dynamic>> licencesTrouvees = [];

    for (var domaine in _licences) {
      if (domaine['subdomains'] != null) {
        for (var subdomaine in domaine['subdomains']) {
          if (subdomaine['licences'] != null) {
            for (var licence in subdomaine['licences']) {
              String nomLicence =
                  licence['nom']?.toString().toLowerCase() ?? '';
              String description =
                  licence['description']?.toString().toLowerCase() ?? '';

              bool found = false;
              if (message.contains(nomLicence)) found = true;

              List<String> motsCles = nomLicence.split(' ');
              for (String mot in motsCles) {
                if (mot.length > 3 && message.contains(mot)) {
                  found = true;
                  break;
                }
              }

              if (description.isNotEmpty &&
                  message.contains(description.split(' ').first)) {
                found = true;
              }

              if (message.contains(
                    domaine['nom']?.toString().toLowerCase() ?? '',
                  ) ||
                  message.contains(
                    subdomaine['nom']?.toString().toLowerCase() ?? '',
                  )) {
                found = true;
              }

              if (found) {
                licencesTrouvees.add({
                  'licence': licence,
                  'domaine': domaine['nom'],
                  'subdomaine': subdomaine['nom'],
                });
              }
            }
          }
        }
      }
    }

    if (licencesTrouvees.isNotEmpty) {
      String response = '''🎓 **Informations sur les licences :**

''';

      for (var info in licencesTrouvees.take(2)) {
        var licence = info['licence'];
        response +=
            '''**${licence['nom']}** ${_getEmojiForDomain(info['domaine'])}
• **Domaine :** ${info['domaine']} - ${info['subdomaine']}
• **Description :** ${licence['description'] ?? 'Formation universitaire de premier cycle'}

**Conditions d'accès :**
''';

        if (licence['condition_acces'] != null) {
          for (var condition in licence['condition_acces']) {
            response += '• $condition\n';
          }
        } else {
          response += '• Baccalauréat requis\n';
        }

        response += '\n**Établissements :**\n';
        if (licence['etablissement'] != null) {
          for (var etablissement in licence['etablissement']) {
            response += '• $etablissement\n';
          }
        } else {
          response += '• Établissements universitaires du Mali\n';
        }

        response += '\n**Débouchés professionnels :**\n';
        if (licence['debouche'] != null) {
          for (var debouche in licence['debouche']) {
            response += '• **${debouche['job']}** : ${debouche['detail']}\n';
          }
        } else {
          response += '• Métiers variés dans le domaine\n';
        }

        response += '\n';
      }

      response +=
          '''💡 **Conseil :** Renseigne-toi sur les conditions spécifiques de chaque licence et les débouchés qui t'intéressent le plus !''';

      return response;
    }

    String response = '''🎓 **Les licences disponibles au Mali :**

Voici les principales catégories de licences selon nos données :

''';

    for (var domaine in _licences.take(5)) {
      response += '''**${domaine['nom']}** ${_getEmojiForDomain(domaine['nom'])}
''';

      if (domaine['subdomains'] != null) {
        for (var subdomaine in domaine['subdomains'].take(2)) {
          response += '• ${subdomaine['nom']}\n';

          if (subdomaine['licences'] != null) {
            for (var licence in subdomaine['licences'].take(2)) {
              response += '  - ${licence['nom']}\n';
            }
          }
        }
      }
      response += '\n';
    }

    response += '''**Pour plus de détails, peux-tu me dire :**
• Quelle licence spécifique t'intéresse ?
• Dans quelle série tu es ?
• Quels sont tes projets professionnels ?''';

    return response;
  }

  String _generateDeboucheResponse(String message, String userProfile) {
    List<Map<String, dynamic>> debouchesTrouves = [];

    for (var domaine in _licences) {
      if (domaine['subdomains'] != null) {
        for (var subdomaine in domaine['subdomains']) {
          if (subdomaine['licences'] != null) {
            for (var licence in subdomaine['licences']) {
              if (licence['debouche'] != null) {
                for (var debouche in licence['debouche']) {
                  String jobTitle =
                      debouche['job']?.toString().toLowerCase() ?? '';
                  String jobDetail =
                      debouche['detail']?.toString().toLowerCase() ?? '';

                  bool found = false;
                  if (message.contains(jobTitle)) found = true;

                  List<String> motsCles = jobTitle.split(' ');
                  for (String mot in motsCles) {
                    if (mot.length > 3 && message.contains(mot)) {
                      found = true;
                      break;
                    }
                  }

                  if (jobDetail.isNotEmpty) {
                    List<String> motsDetail = jobDetail.split(' ');
                    for (String mot in motsDetail) {
                      if (mot.length > 4 && message.contains(mot)) {
                        found = true;
                        break;
                      }
                    }
                  }

                  if (found) {
                    debouchesTrouves.add({
                      'job': debouche['job'],
                      'detail': debouche['detail'],
                      'licence': licence['nom'],
                      'domaine': domaine['nom'],
                    });
                  }
                }
              }
            }
          }
        }
      }
    }

    for (var serie in _seriesMali) {
      if (serie['universite'] != null) {
        for (var universite in serie['universite']) {
          if (universite['fac'] != null) {
            for (var faculte in universite['fac']) {
              if (faculte['licence'] != null) {
                for (var licence in faculte['licence']) {
                  if (licence['debouche'] != null) {
                    for (var debouche in licence['debouche']) {
                      if (message.contains(debouche.toString().toLowerCase())) {
                        debouchesTrouves.add({
                          'job': debouche.toString(),
                          'detail': 'Débouché de la licence ${licence['nom']}',
                          'licence': licence['nom'],
                          'domaine': faculte['nom'],
                        });
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }

    if (debouchesTrouves.isNotEmpty) {
      String response = '''💼 **Débouchés professionnels trouvés :**

''';

      for (var debouche in debouchesTrouves.take(3)) {
        response +=
            '''**${debouche['job']}**
• **Description :** ${debouche['detail']}
• **Formation :** ${debouche['licence']}
• **Domaine :** ${debouche['domaine']}

''';
      }

      response += '''**Pour t'orienter précisément, peux-tu me dire :**
• Dans quelle série tu es ?
• Quelles sont tes matières préférées ?
• As-tu une idée du domaine qui t'intéresse ?''';

      return response;
    }

    String response = '''💼 **Les débouchés professionnels par domaine :**

Voici les principaux débouchés selon nos données :

''';

    int count = 0;
    for (var domaine in _licences.take(3)) {
      if (count >= 10) break;

      response += '''**${domaine['nom']}** ${_getEmojiForDomain(domaine['nom'])}
''';

      if (domaine['subdomains'] != null) {
        for (var subdomaine in domaine['subdomains'].take(1)) {
          if (subdomaine['licences'] != null) {
            for (var licence in subdomaine['licences'].take(1)) {
              if (licence['debouche'] != null) {
                for (var debouche in licence['debouche'].take(3)) {
                  response += '• ${debouche['job']}\n';
                  count++;
                }
              }
            }
          }
        }
      }
      response += '\n';
    }

    response += '''**Pour t'orienter précisément, dis-moi :**
• Ta série actuelle
• Tes matières préférées
• Tes centres d'intérêt professionnels
• Un métier spécifique qui t'intéresse''';

    return response;
  }

  String _generateConditionResponse(String message, String userProfile) {
    Map<String, String> conditionsSpecifiques = {};
    Map<String, String> fraisSpecifiques = {};

    for (var serie in _seriesMali) {
      if (serie['universite'] != null) {
        for (var universite in serie['universite']) {
          if (universite['fac'] != null) {
            for (var faculte in universite['fac']) {
              String nomFaculte = faculte['nom']?.toString() ?? '';
              if (faculte['condition'] != null) {
                conditionsSpecifiques[nomFaculte] = faculte['condition']
                    .toString();
              }
              if (faculte['frais'] != null) {
                fraisSpecifiques[nomFaculte] = faculte['frais'].toString();
              }
            }
          }
        }
      }
    }

    for (var domaine in _licences) {
      if (domaine['subdomains'] != null) {
        for (var subdomaine in domaine['subdomains']) {
          if (subdomaine['licences'] != null) {
            for (var licence in subdomaine['licences']) {
              if (licence['condition_acces'] != null) {
                String nomLicence = licence['nom']?.toString() ?? '';
                conditionsSpecifiques[nomLicence] = licence['condition_acces']
                    .join(', ');
              }
            }
          }
        }
      }
    }

    String response = '''📋 **Conditions d'accès aux formations :**

**Généralement requises :**
• Baccalauréat ou équivalent
• Bon niveau dans les matières principales
• Dossier scolaire solide

**Conditions spécifiques selon nos données :**
''';

    int count = 0;
    for (var entry in conditionsSpecifiques.entries.take(5)) {
      response += '''• **${entry.key} :** ${entry.value}
''';
      count++;
    }

    response += '''**Frais d'inscription :**
''';

    for (var entry in fraisSpecifiques.entries.take(3)) {
      response += '''• **${entry.key} :** ${entry.value}
''';
    }

    response += '''**Pour des informations précises, peux-tu me dire :**
• Quelle licence ou faculté t'intéresse ?
• Dans quelle série tu es ?
• Ton niveau dans les matières principales ?
• Tes préférences d'établissement ?''';

    return response;
  }

  String _generateUniversiteResponse(String message, String userProfile) {
    Set<String> universites = {};
    Map<String, List<String>> faculteParUniversite = {};

    for (var serie in _seriesMali) {
      if (serie['universite'] != null) {
        for (var universite in serie['universite']) {
          String nomUniversite = universite['nom']?.toString() ?? '';
          universites.add(nomUniversite);

          if (!faculteParUniversite.containsKey(nomUniversite)) {
            faculteParUniversite[nomUniversite] = [];
          }

          if (universite['fac'] != null) {
            for (var faculte in universite['fac']) {
              String nomFaculte = '${faculte['nom']} (${faculte['abre']})';
              if (!faculteParUniversite[nomUniversite]!.contains(nomFaculte)) {
                faculteParUniversite[nomUniversite]!.add(nomFaculte);
              }
            }
          }
        }
      }
    }

    String response = '''🏛️ **Universités et établissements au Mali :**

Voici les universités disponibles selon nos données :

''';

    for (var universite in universites.take(5)) {
      response += '''**$universite**
''';

      if (faculteParUniversite.containsKey(universite)) {
        for (var faculte in faculteParUniversite[universite]!.take(3)) {
          response += '• $faculte\n';
        }
      }

      for (var serie in _seriesMali) {
        if (serie['universite'] != null) {
          for (var uni in serie['universite']) {
            if (uni['nom'] == universite && uni['fac'] != null) {
              for (var faculte in uni['fac'].take(1)) {
                if (faculte['condition'] != null) {
                  response += '  - Conditions : ${faculte['condition']}\n';
                }
                if (faculte['frais'] != null) {
                  response += '  - Frais : ${faculte['frais']}\n';
                }
                break;
              }
            }
          }
        }
      }
      response += '\n';
    }

    response += '''**Informations générales :**
• **Conditions d'accès :** Baccalauréat ou équivalent
• **Frais d'inscription :** Généralement entre 5 000 et 10 000 FCFA
• **Carte d'étudiant :** Environ 1 000 FCFA

**Pour des informations détaillées, dis-moi :**
• Quelle formation t'intéresse ?
• Dans quelle ville tu souhaites étudier ?
• Tes préférences (public/privé) ?
• Ta série actuelle pour des conseils spécifiques''';

    return response;
  }

  String _generateMatiereResponse(String message, String userProfile) {
    String matiere = '';
    String conseil = '';

    if (message.contains('math')) {
      matiere = 'Mathématiques';
      conseil =
          'Les mathématiques ouvrent la voie aux sciences, à l\'informatique, à l\'économie et à l\'ingénierie. Tu peux envisager des licences en informatique, économie, ou sciences.';
    } else if (message.contains('sciences')) {
      matiere = 'Sciences';
      conseil =
          'Les sciences (physique, chimie, biologie) sont excellentes pour la médecine, l\'ingénierie, la recherche. Considère les licences scientifiques ou médicales.';
    } else if (message.contains('français')) {
      matiere = 'Français';
      conseil =
          'Le français est essentiel pour le droit, les lettres, l\'enseignement, la communication. Pense aux licences en lettres, droit, ou communication.';
    } else if (message.contains('histoire')) {
      matiere = 'Histoire';
      conseil =
          'L\'histoire développe l\'analyse et la réflexion. Excellente pour le droit, l\'enseignement, la recherche, ou les sciences politiques.';
    } else if (message.contains('anglais')) {
      matiere = 'Anglais';
      conseil =
          'L\'anglais est crucial pour les relations internationales, le commerce, la traduction. Considère les licences en langues ou commerce international.';
    } else if (message.contains('philosophie')) {
      matiere = 'Philosophie';
      conseil =
          'La philosophie développe la réflexion critique. Excellente pour le droit, l\'enseignement, la recherche, ou les sciences humaines.';
    }

    return '''📚 **$matiere - Orientation conseillée :**

$conseil

**Licences recommandées :**
• Selon tes autres matières préférées
• En fonction de tes projets professionnels
• Selon tes centres d'intérêt

**Pour un conseil personnalisé, dis-moi :**
- Ta série actuelle
- Tes autres matières préférées
- Tes projets d'études''';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Conseiller AI'),
      body: Column(
        children: [
          // En-tête du conseiller
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.primaryContainer],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.psychology, color: Colors.white, size: 32),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Toumany Diarra',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Expert en Conseil d\'Orientation',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: Duration(milliseconds: 1000),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: TweenAnimationBuilder<double>(
                          duration: Duration(milliseconds: 1000),
                          tween: Tween(begin: 0.0, end: 1.0),
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: 0.5 + (value * 0.5),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'En ligne',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Zone de messages
          Expanded(
            child: Container(
              color: colorScheme.surface,
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.all(16),
                itemCount: _messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length && _isTyping) {
                    return _buildTypingIndicator();
                  }
                  return _buildMessage(_messages[index]);
                },
              ),
            ),
          ),

          // Zone de saisie
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: colorScheme.outline.withOpacity(0.3),
                      ),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Posez votre question...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        suffixIcon: IconButton(
                          onPressed: _sendMessage,
                          icon: Icon(
                            Icons.send_rounded,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(ChatMessage message) {
    final colorScheme = Theme.of(context).colorScheme;
    final isUser = message.isUser;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.psychology, color: Colors.white, size: 20),
            ),
            SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isUser
                        ? colorScheme.primary
                        : colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 16,
                      color: isUser
                          ? Colors.white
                          : colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  _formatTime(message.timestamp),
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          if (isUser) ...[
            SizedBox(width: 12),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colorScheme.secondary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.psychology, color: Colors.white, size: 20),
          ),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [_buildDot(0), _buildDot(1), _buildDot(2)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      margin: EdgeInsets.only(right: 4),
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
      child: FutureBuilder(
        future: Future.delayed(Duration(milliseconds: index * 200)),
        builder: (context, snapshot) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 600),
            decoration: BoxDecoration(
              color: snapshot.connectionState == ConnectionState.done
                  ? Colors.grey
                  : Colors.grey.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
          );
        },
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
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
}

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
