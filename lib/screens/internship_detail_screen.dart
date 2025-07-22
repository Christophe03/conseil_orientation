import 'package:flutter/material.dart';

class InternshipDetailScreen extends StatelessWidget {
  final Map<String, dynamic> internship;
  const InternshipDetailScreen({Key? key, required this.internship})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(internship['titre'] ?? 'Détail Stage'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          if (internship['image'] != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                internship['image'],
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.business),
            title: Text('Entreprise'),
            subtitle: Text(internship['entreprise'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.location_city),
            title: Text('Ville'),
            subtitle: Text(internship['ville'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.category),
            title: Text('Domaines'),
            subtitle: Text((internship['domaines'] as List).join(', ')),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profils'),
            subtitle: Text((internship['profils'] as List).join(', ')),
          ),
          ListTile(
            leading: Icon(Icons.email),
            title: Text('Email'),
            subtitle: Text(internship['email'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.phone),
            title: Text('Téléphone'),
            subtitle: Text(internship['telephone'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.file_copy),
            title: Text('Documents à fournir'),
            subtitle: Text(internship['documents'] ?? ''),
          ),
          ListTile(
            leading: Icon(Icons.description),
            title: Text('Description'),
            subtitle: Text(internship['description'] ?? ''),
          ),
        ],
      ),
    );
  }
}
