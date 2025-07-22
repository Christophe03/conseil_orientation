import 'package:flutter/material.dart';
import 'scholarship_detail_screen.dart';

class ScholarshipsScreen extends StatelessWidget {
  ScholarshipsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> scholarships = [
    {
      'titre': 'Bourse Excellence France',
      'organisme': 'Ambassade de France',
      'montant': '10 000 €/an',
      'date_limite': '2024-07-15',
      'type': 'Licence',
      'description':
          'Bourse pour étudiants excellents souhaitant poursuivre des études en France.',
      'criteres':
          'Excellence académique, admission dans une université française.',
      'documents': 'Relevés de notes, lettre de motivation, CV.',
      'contact': 'france.bourses@email.fr',
      'lien': 'https://france-bourses.fr',
      'image':
          'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
    },
    {
      'titre': 'Bourse Master Algérie',
      'organisme': 'Ministère de l’Enseignement Supérieur',
      'montant': '500 000 DA/an',
      'date_limite': '2024-08-01',
      'type': 'Master',
      'description': 'Bourse pour étudiants algériens en master.',
      'criteres': 'Licence validée, dossier académique solide.',
      'documents': 'Diplôme, relevés, lettre de motivation.',
      'contact': 'contact@mesrs.dz',
      'lien': 'https://mesrs.dz/bourses',
      'image':
          'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=400&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bourses d\'étude')),
      body: ListView.builder(
        itemCount: scholarships.length,
        itemBuilder: (context, i) {
          final bourse = scholarships[i];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: bourse['image'] != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        bourse['image'],
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    )
                  : null,
              title: Text(bourse['titre']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Organisme : ${bourse['organisme']}'),
                  Text('Montant : ${bourse['montant']}'),
                  Text('Date limite : ${bourse['date_limite']}'),
                  Text('Type : ${bourse['type']}'),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ScholarshipDetailScreen(scholarship: bourse),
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
