import 'package:flutter/material.dart';
import 'package:conseil_orientation/widgets/adaptive_image.dart';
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
      'imageUrl': 'assets/images/avocat.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Métiers et Débouchés'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];
          return Card(
            margin: EdgeInsets.only(bottom: 16.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => JobDetailScreen(
                      nom: job['nom'],
                      description: job['description'],
                      formations: List<String>.from(job['formations']),
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image d'en-tête
                  Container(
                    height: 150,
                    child: AdaptiveImage(
                      imageUrl: job['imageUrl'] ?? 'assets/images/default_job.jpg',
                      fit: BoxFit.cover,
                      placeholder: Container(
                        color: Colors.grey[200],
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: Container(
                        color: Colors.grey[200],
                        child: Icon(Icons.work_outline, size: 48, color: Colors.grey[400]),
                      ),
                    ),
                  ),
                  // Contenu de la carte
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              job['icon'],
                              size: 24,
                              color: Theme.of(context).primaryColor,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                job['nom'],
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          job['description'],
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => JobFormationsScreen(
                                  jobName: job['nom'],
                                  formations: List<String>.from(job['formations']),
                                ),
                              ),
                            );
                          },
                          child: Text('Voir les formations'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
