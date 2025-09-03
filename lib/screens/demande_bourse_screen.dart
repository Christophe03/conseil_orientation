import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DemandeDeBourseScreen extends StatelessWidget {
  const DemandeDeBourseScreen({Key? key}) : super(key: key);

  void _openLink(String url, BuildContext context) async {
    try {
      final Uri uri = Uri.parse(url);

      // Vérifier si l'URL peut être lancée
      if (await canLaunchUrl(uri)) {
        // Essayer de lancer l'URL avec différents modes
        bool launched = false;

        // Essayer d'abord en mode application externe
        try {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          launched = true;
        } catch (e) {
          // Si ça échoue, essayer en mode inAppWebView
          try {
            await launchUrl(uri, mode: LaunchMode.inAppWebView);
            launched = true;
          } catch (e2) {
            // Si ça échoue aussi, essayer en mode platformDefault
            try {
              await launchUrl(uri, mode: LaunchMode.platformDefault);
              launched = true;
            } catch (e3) {
              launched = false;
            }
          }
        }

        if (!launched) {
          throw Exception('Impossible de lancer l\'URL');
        }
      } else {
        // Si l'URL ne peut pas être lancée, essayer de l'ouvrir dans le navigateur
        final browserUri = Uri.parse('https://$url');
        if (await canLaunchUrl(browserUri)) {
          await launchUrl(browserUri, mode: LaunchMode.externalApplication);
        } else {
          throw Exception('Impossible d\'ouvrir le lien');
        }
      }
    } catch (e) {
      // Afficher un message d'erreur plus informatif
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erreur: Impossible d\'ouvrir le lien. Vérifiez votre connexion internet.',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = Colors.blueAccent;
    final bgPage = isDark ? const Color(0xFF23272A) : Colors.white;
    final bgCard = isDark
        ? Colors.grey[850]!.withOpacity(0.97)
        : Colors.white.withOpacity(0.96);
    final borderCard = isDark
        ? Colors.blueAccent.withOpacity(0.18)
        : Colors.blueAccent.withOpacity(0.13);
    final textColor =
        theme.textTheme.bodyMedium?.color ??
        (isDark ? Colors.white : Colors.black87);
    final sectionTitleColor = accent;
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(title: const Text('Demande de bourse'), centerTitle: true),
      body: Container(
        color: bgPage,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Icon(Icons.school, color: accent, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'CRITÈRES D’ATTRIBUTION DE LA BOURSE NATIONALE',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: accent,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _glassCard(
              bgColor: bgCard,
              borderSideColor: borderCard,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'La bourse est une aide financière allouée aux étudiants réguliers de nationalité malienne éligible aux critères suivants :',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _critere(
                    '1°) La performance',
                    [
                      'De 10 à 10,50 : 0 point',
                      'De 10,51 à 11,50 : 2 points',
                      'De 11,51 à 13,50 : 3 points',
                      'À partir de 13,51 : 5 points',
                    ],
                    accent,
                    textColor: textColor,
                  ),
                  _critere(
                    '2°) La Scolarité',
                    [
                      '3 ans au secondaire : 5 points',
                      '4 ans au secondaire : 3 points',
                      '5 ans au secondaire : 0 point',
                    ],
                    accent,
                    textColor: textColor,
                  ),
                  _critere(
                    '3°) Le Genre',
                    [
                      'Les bacheliers du genre féminin bénéficient d’une bonification d’un (1) point.',
                    ],
                    accent,
                    textColor: textColor,
                  ),
                  _critere(
                    '4°) La Situation sociale',
                    [
                      'Les nouveaux bacheliers orphelins de père ou de mère bénéficient d’une bonification de deux (2) points.',
                    ],
                    accent,
                    textColor: textColor,
                  ),
                  _critere(
                    '5°) Points bonus pour les scientifiques',
                    [
                      'Les nouveaux bacheliers classés dans l’une des filières scientifiques suivantes bénéficient d’une bonification de deux (2) points :',
                      'TSE, TSEXP, TSECO, MTI, MTE, MTGC, GMI, GCO, GEN, GM, GELN, GEL, CF, GC.',
                    ],
                    accent,
                    textColor: textColor,
                  ),
                  const SizedBox(height: 10),
                  Divider(),
                  Text(
                    'Remarque :',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'La bourse entière est accordée aux nouveaux bacheliers qui remplissent les critères d’attribution ou aux étudiants bénéficiaires de la demi-bourse qui passent en classe supérieure. La demi-bourse est attribuée aux nouveaux bacheliers ayant obtenu six (6) points, ainsi qu’aux étudiants sans bourse qui passent en classe supérieure. Le redoublement entraine la perte systématique d’une demi-bourse.',
                    style: TextStyle(fontSize: 13, color: textColor),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Les trousseaux sont accordés à tous les étudiants réguliers de nationalité malienne inscrits dans une structure universitaire.',
                    style: TextStyle(fontSize: 13, color: textColor),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Les allocations de vacances sont payées aux étudiants réguliers inscrits bénéficiaires de la bourse entière ou la demi-bourse.',
                    style: TextStyle(fontSize: 13, color: textColor),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(Icons.folder_copy, color: sectionTitleColor, size: 24),
                const SizedBox(width: 8),
                Text(
                  'DOSSIERS À FOURNIR',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: sectionTitleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _glassCard(
              bgColor: bgCard,
              borderSideColor: borderCard,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _doc('Une fiche de demande de bourse'),
                  _doc(
                    'Un extrait d’acte de naissance ou du jugement supplétif en tenant lieu',
                  ),
                  _doc('Un certificat de nationalité'),
                  _doc('Le relevé des notes obtenues au baccalauréat'),
                  _doc('Un certificat de décès du parent défunt s’il y a lieu'),
                  const SizedBox(height: 8),
                  Text(
                    'Remarque : Toute demande, adressée au CENOU, qui ne comportera pas le numéro matricule national de l’intéressé sera rejetée.',
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.red[200] : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(Icons.list_alt, color: sectionTitleColor, size: 24),
                const SizedBox(width: 8),
                Text(
                  'ÉTAPES DE DEMANDE DE BOURSE',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: sectionTitleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _etape(
              '1. Au niveau des bacheliers',
              [
                'Télécharger l’Application Mobile « CENOU Mali » sur le Play Store :',
                'Créer un compte MONCENOU dans l’application',
                'Payer en ligne les frais de contribution aux œuvres universitaires (via un compte SAMA Money)',
                'Charger les pièces demandées (extrait d’acte de naissance, certificat de nationalité, relevé des notes et photos)',
                'Récupérer le récépissé de dépôt de demande de bourse, si la demande est validée par le CENOU',
                'Corriger les pièces rejetées via l’application si besoin',
              ],
              context,
              accent: accent,
              appLink:
                  'https://play.google.com/store/apps/details?id=com.cenoumali.moncenouapp&hl=fr',
              textColor: textColor,
              bgColor: bgCard,
              borderSideColor: borderCard,
            ),
            _etape(
              '2. Au niveau du CENOU',
              [
                'Vérification des pièces déposées en ligne',
                'Rejet des pièces (illisibles, erronées, non conformes)',
                'Validation des pièces conformes',
                'Notification dans l’application MONCENOU en cas de rejet ou de validation',
                'Invitation au dépôt physique pour les pièces sociales (certificat de décès, maladie, handicap, etc.)',
                'Remise du récépissé de dépôt avec le nombre de points obtenus',
              ],
              context,
              accent: accent,
              textColor: textColor,
              bgColor: bgCard,
              borderSideColor: borderCard,
            ),
            _etape(
              '3. Au niveau de SAMA Money',
              [
                'Création des comptes SAMA des étudiants',
                'Envoi au CENOU des fichiers d’enrôlement via API',
              ],
              context,
              accent: accent,
              samaLink: 'http://cenou.sama.money/home',
              textColor: textColor,
              bgColor: bgCard,
              borderSideColor: borderCard,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  color: sectionTitleColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'CRÉATION DE COMPTE SAMA',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: sectionTitleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _etape(
              'Étapes',
              [
                'Se rendre sur la plate-forme d’enrôlement',
                'Remplir le formulaire avec les informations du baccalauréat',
                'Téléverser les photos des documents demandés : extrait de naissance, attestation originale du baccalauréat, fiche de la puce téléphone, pièce d’identité, photo de profil',
                'Valider le dépôt',
                'Consulter la validation ou le rejet de la demande via le site',
                'Corriger le document en cas de rejet et valider à nouveau',
                'Recevoir un SMS avec les codes de connexion',
              ],
              context,
              accent: accent,
              samaLink: 'http://cenou.sama.money/home',
              textColor: textColor,
              bgColor: bgCard,
              borderSideColor: borderCard,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(Icons.info_outline, color: sectionTitleColor, size: 24),
                const SizedBox(width: 8),
                Text(
                  'DOCUMENTS REQUIS',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: sectionTitleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _glassCard(
              bgColor: bgCard,
              borderSideColor: borderCard,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _doc('L’original de l’attestation du baccalauréat'),
                  _doc('L’extrait d’acte de naissance'),
                  _doc(
                    'La fiche d’identification de la carte SIM de l’opérateur téléphonique',
                  ),
                  _doc(
                    'Une pièce d’identité en cours de validité (Carte d’Identité Nationale, Passeport, Carte NINA, Carte Biométrique ou fiche descriptive individuelle pour les moins de 18 ans)',
                  ),
                  _doc(
                    'La fiche d’identification de la carte SIM et la pièce d’identité doivent être au nom d’une même personne',
                  ),
                  _doc('Une photo de profil de l’étudiant'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glassCard({
    required Widget child,
    Color? bgColor,
    Color? borderSideColor,
  }) {
    final effectiveColor = bgColor ?? Colors.white.withOpacity(0.96);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: borderSideColor ?? Colors.transparent),
        backgroundBlendMode: BlendMode.luminosity,
      ),
      child: Padding(padding: const EdgeInsets.all(16.0), child: child),
    );
  }

  Widget _critere(
    String titre,
    List<String> points,
    Color accent, {
    Color? textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: TextStyle(fontWeight: FontWeight.w600, color: accent),
          ),
          ...points.map(
            (e) => Padding(
              padding: const EdgeInsets.only(left: 12, top: 2),
              child: Builder(
                builder: (context) {
                  final isDark =
                      Theme.of(context).brightness == Brightness.dark;
                  final color =
                      textColor ?? (isDark ? Colors.white : Colors.black87);
                  return Text(
                    '• $e',
                    style: TextStyle(fontSize: 13, color: color),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _doc(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2.5),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 15)),
        Expanded(
          child: Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              final color = isDark ? Colors.white : Colors.black87;
              return Text(text, style: TextStyle(fontSize: 14, color: color));
            },
          ),
        ),
      ],
    ),
  );

  Widget _etape(
    String titre,
    List<String> steps,
    BuildContext context, {
    Color? accent,
    String? appLink,
    String? samaLink,
    Color? textColor,
    Color? bgColor,
    Color? borderSideColor,
  }) {
    return _glassCard(
      bgColor: bgColor,
      borderSideColor: borderSideColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: accent ?? Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 6),
          ...steps.asMap().entries.map((entry) {
            int idx = entry.key;
            String step = entry.value;
            Widget content = Text(
              '${idx + 1}. $step',
              style: TextStyle(fontSize: 14, color: textColor),
            );
            if (appLink != null && idx == 0) {
              content = Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: content),
                  IconButton(
                    icon: const Icon(Icons.open_in_new, color: Colors.blue),
                    onPressed: () => _openLink(appLink, context),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              );
            }
            if (samaLink != null &&
                (step.toLowerCase().contains('plate-forme') ||
                    step.toLowerCase().contains('site'))) {
              content = Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: content),
                  IconButton(
                    icon: const Icon(Icons.open_in_new, color: Colors.blue),
                    onPressed: () => _openLink(samaLink, context),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              );
            }
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.5),
              child: content,
            );
          }).toList(),
        ],
      ),
    );
  }
}
