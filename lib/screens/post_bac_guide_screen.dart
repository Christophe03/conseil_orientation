import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Assure-toi d'ajouter url_launcher dans pubspec.yaml

class InscriptionEnLigneBlock extends StatelessWidget {
  const InscriptionEnLigneBlock({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(Icons.app_registration, color: Colors.blue),
      title: const Text(
        '2. Inscription en ligne',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _step(
                1,
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      const TextSpan(text: "Allez sur le site web "),
                      _link(
                        "www.campusmali.ml",
                        () => _openLink("http://www.campusmali.ml", context),
                      ),
                      const TextSpan(
                        text: " et cliquez sur préinscription en ligne;",
                      ),
                    ],
                  ),
                ),
              ),
              _step(
                2,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Choisissez votre profil «"),
                      TextSpan(
                        text: "bachelier de l’année en cours",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: "», cliquez sur la petite flèche «"),
                      TextSpan(
                        text: ">",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: "»;"),
                    ],
                  ),
                ),
              ),
              _step(3, _simpleLink("Créer un compte")),
              _step(
                4,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "Remplissez le formulaire qui s’ouvre avec les informations demandées et cliquez sur la petite flèche «",
                      ),
                      TextSpan(
                        text: ">",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: "» pour "),
                      TextSpan(
                        text: "valider",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: " ;"),
                    ],
                  ),
                ),
              ),
              _step(
                5,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "Un email @campusmali.ml et un mot de passe provisoire sont créés automatiquement pour vous. veuillez ",
                      ),
                      TextSpan(
                        text: "noter ces informations importantes",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: " puis cliquez sur le "),
                      TextSpan(
                        text: "logo campusmali en bas pour valider",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(
                        text:
                            ". Vous serez redirigé vers l’interface de connexion à gmail.;",
                      ),
                    ],
                  ),
                ),
              ),
              _step(
                6,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "Entrez votre email créé à l’étape précédente et votre mot de passe provisoire. ",
                      ),
                      TextSpan(
                        text:
                            "Votre adresse mail campusmali sera alors active;",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _step(
                7,
                RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: [
                      _link(
                        "Revenez sur campusmali.ml",
                        () => _openLink("http://www.campusmali.ml", context),
                      ),
                      const TextSpan(text: " et cliquez "),
                      const TextSpan(
                        text: "toujours sur préinscription en ligne.",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      const TextSpan(text: " Entrez votre "),
                      const TextSpan(
                        text: "identifiant ou numéro de téléphone",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      const TextSpan(text: " et "),
                      const TextSpan(
                        text: "le mot de passe provisoire.",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      const TextSpan(text: " Il vous sera alors demandé de "),
                      const TextSpan(
                        text: "changer votre mot de passe provisoire",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      const TextSpan(
                        text:
                            " par un autre de votre choix, que vous n’allez pas oublier;",
                      ),
                    ],
                  ),
                ),
              ),
              _step(
                8,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Renseignez le formulaire "),
                      TextSpan(
                        text:
                            "qui se présente à vous avant de faire vos trois choix de formation.(Filière que vous voulez faire).",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                      TextSpan(text: "\n"),
                      TextSpan(
                        text:
                            "Il faut mettre dans vos choix au moins une formation non sélective(c'est à dire qui n'est ni sur concours ni sur selection de dossier)",
                        style: TextStyle(color: Colors.red),
                      ),
                      TextSpan(text: ";"),
                    ],
                  ),
                ),
              ),
              _step(
                9,
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            "N’oubliez pas d’enregistrer et de cliquer sur «envoyer»",
                      ),
                      TextSpan(
                        text: " et cliquez sur préinscription en ligne;",
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static void _openLink(String url, BuildContext context) async {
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

  static Widget _step(int num, Widget content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$num - ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: content),
        ],
      ),
    );
  }

  static InlineSpan _link(String text, VoidCallback onTap) {
    return WidgetSpan(
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.blue,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  static Widget _simpleLink(String text) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text,
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
          const TextSpan(text: ";"),
        ],
      ),
    );
  }
}

class PostBacGuideScreen extends StatelessWidget {
  const PostBacGuideScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Parcours post-BAC'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Étapes à suivre après le BAC',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Theme.of(context).primaryColor,
            ),
          ),
          SizedBox(height: 18),
          ExpansionTile(
            leading: Icon(
              Icons.info_outline,
              color: Theme.of(context).primaryColor,
            ),
            title: Text(
              '1. À propos de Campus Mali',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
                child: Text(
                  "Campus Mali est la plateforme nationale d’orientation et d’inscription post-bac. Elle centralise toutes les informations et démarches pour les nouveaux bacheliers.",
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: InscriptionEnLigneBlock(),
          ),
          ExpansionTile(
            leading: Icon(Icons.track_changes, color: Colors.green),
            title: Text(
              '3. Suivre son dossier',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
                child: Text(
                  "Consultez souvent votre compte pour voir l’évolution de votre candidature.\nUne fois votre choix confirmé, vous devez aller vous inscrire physiquement dans votre structure d’accueil avec les dossiers demandés.",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
