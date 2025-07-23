import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'language_screen.dart';
import 'theme_screen.dart';
import 'about_screen.dart';
import '../widgets/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  String theme = 'Système';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Paramètres',
        showLogo: false, // N'affiche pas le logo, uniquement le titre
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Modifier le profil'),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => ProfileScreen()));
            },
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Changer le mot de passe'),
            onTap: () {
              // Afficher un dialogue ou aller sur une page dédiée
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Changer le mot de passe'),
                  content: Text('Fonctionnalité à implémenter.'),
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
            leading: Icon(Icons.language),
            title: Text('Langue'),
            subtitle: Text('Français / Anglais'),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => LanguageScreen()));
            },
          ),
          ListTile(
            leading: Icon(Icons.color_lens),
            title: Text('Thème'),
            subtitle: Text(theme),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => ThemeScreen()));
            },
          ),
          SwitchListTile(
            secondary: Icon(Icons.notifications),
            title: Text('Notifications'),
            value: notificationsEnabled,
            onChanged: (val) {
              setState(() => notificationsEnabled = val);
            },
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text('Confidentialité'),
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
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Déconnexion', style: TextStyle(color: Colors.red)),
            onTap: () {
              // Action de déconnexion à implémenter
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
