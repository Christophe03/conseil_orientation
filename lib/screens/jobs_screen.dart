import 'package:flutter/material.dart';
import 'job_formations_screen.dart';
import 'job_detail_screen.dart';

class JobsScreen extends StatelessWidget {
  JobsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> jobs = [
    {
      'nom': 'Développeur mobile',
      'icon': Icons.phone_android,
      'description': 'Conçoit et développe des applications mobiles.',
      'formations': [
        'BTS Informatique',
        'Licence Informatique',
        'Master Développement Mobile',
      ],
    },
    {
      'nom': 'Infirmier',
      'icon': Icons.local_hospital,
      'description': 'Soins aux patients en milieu hospitalier.',
      'formations': ['DE Infirmier', 'Licence Sciences Infirmières'],
    },
    {
      'nom': 'Architecte',
      'icon': Icons.architecture,
      'description': 'Conçoit des bâtiments et espaces urbains.',
      'formations': ['Licence Architecture', 'Master Architecture'],
    },
    {
      'nom': 'Comptable',
      'icon': Icons.account_balance,
      'description': 'Gère la comptabilité d’une entreprise.',
      'formations': ['BTS Comptabilité', 'Licence Gestion', 'Master Finance'],
    },
    {
      'nom': 'Avocat',
      'icon': Icons.gavel,
      'description': 'Représente et conseille ses clients en justice.',
      'formations': ['Licence Droit', 'Master Droit', 'CAPA'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Métiers & Débouchés'), centerTitle: true),
      body: ListView.builder(
        itemCount: jobs.length,
        itemBuilder: (context, i) {
          final job = jobs[i];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: Icon(
                job['icon'],
                size: 36,
                color: Theme.of(context).primaryColor,
              ),
              title: Text(
                job['nom'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(job['description']),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => JobDetailScreen(
                      nom: job['nom'],
                      description: job['description'],
                      formations: List<String>.from(job['formations']),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
