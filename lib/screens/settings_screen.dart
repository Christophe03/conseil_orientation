import 'package:flutter/material.dart';

import 'theme_screen.dart';
import 'about_screen.dart';
import '../widgets/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String theme = 'Système';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Paramètres', showLogo: false),
      body: Container(
        color: Theme.of(context).colorScheme.surface,
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.color_lens),
              title: Text(
                'Thème',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                theme,
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => ThemeScreen()));
              },
            ),

            ListTile(
              leading: Icon(Icons.privacy_tip),
              title: Text(
                'Confidentialité',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Confidentialité'),
                    content: Text(
                      'Vos données sont confidentielles et ne seront jamais partagées sans votre consentement.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('À propos'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => AboutScreen()));
              },
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}
