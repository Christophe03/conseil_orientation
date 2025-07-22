import 'package:flutter/material.dart';

class ScholarshipDetailScreen extends StatelessWidget {
  final Map<String, dynamic> scholarship;
  const ScholarshipDetailScreen({Key? key, required this.scholarship})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(scholarship['titre'] ?? 'Détail Bourse'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          if (scholarship['image'] != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                scholarship['image'],
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.account_balance),
            title: Text('Organisme'),
            subtitle: Text(scholarship['organisme'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.monetization_on),
            title: Text('Montant'),
            subtitle: Text(scholarship['montant'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.date_range),
            title: Text('Date limite'),
            subtitle: Text(scholarship['date_limite'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.school),
            title: Text('Type'),
            subtitle: Text(scholarship['type'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.description),
            title: Text('Description'),
            subtitle: Text(scholarship['description'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.check_circle_outline),
            title: Text('Critères'),
            subtitle: Text(scholarship['criteres'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.file_copy),
            title: Text('Documents requis'),
            subtitle: Text(scholarship['documents'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.email),
            title: Text('Contact'),
            subtitle: Text(scholarship['contact'] ?? ''),
          ),
          if (scholarship['lien'] != null)
            ListTile(
              leading: Icon(Icons.link),
              title: Text('Lien'),
              subtitle: Text(scholarship['lien']),
              onTap: () {
                // Ici tu pourrais ouvrir le lien dans un navigateur
              },
            ),
        ],
      ),
    );
  }
}
