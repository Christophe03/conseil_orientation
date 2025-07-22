import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, dynamic>> notifications = [
    {
      'id': 1,
      'titre': 'Nouvelle bourse disponible',
      'contenu': 'Découvrez la nouvelle bourse Excellence France !',
      'date': '2024-06-12',
      'lu': false,
    },
    {
      'id': 2,
      'titre': 'Réponse à votre question',
      'contenu': 'Votre conseiller a répondu à votre question.',
      'date': '2024-06-11',
      'lu': false,
    },
    {
      'id': 3,
      'titre': 'Nouvelle actualité',
      'contenu': 'Université Alpha organise une journée portes ouvertes.',
      'date': '2024-06-10',
      'lu': true,
    },
    {
      'id': 4,
      'titre': 'Mise à jour de votre profil',
      'contenu': 'Votre profil a été mis à jour avec succès.',
      'date': '2024-06-09',
      'lu': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final nonLues = notifications.where((n) => !n['lu']).toList();
    final lues = notifications.where((n) => n['lu']).toList();
    return Scaffold(
      appBar: AppBar(title: Text('Notifications'), centerTitle: true),
      body: ListView(
        children: [
          if (nonLues.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Non lues',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ...nonLues.map(
            (n) => ListTile(
              leading: Icon(Icons.notifications_active, color: Colors.red),
              title: Text(
                n['titre'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(n['contenu']),
              trailing: Text(n['date'], style: TextStyle(fontSize: 12)),
              tileColor: Colors.red.withOpacity(0.07),
              onTap: () {
                setState(() {
                  n['lu'] = true;
                });
              },
            ),
          ),
          if (lues.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Lues',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ...lues.map(
            (n) => ListTile(
              leading: Icon(Icons.notifications, color: Colors.grey),
              title: Text(n['titre']),
              subtitle: Text(n['contenu']),
              trailing: Text(n['date'], style: TextStyle(fontSize: 12)),
              tileColor: Colors.grey.withOpacity(0.05),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
