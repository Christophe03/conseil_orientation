import 'package:flutter/material.dart';
import 'scholarship_detail_screen.dart';
import '../widgets/custom_app_bar.dart';

class ScholarshipScreen extends StatefulWidget {
  const ScholarshipScreen({Key? key}) : super(key: key);

  @override
  State<ScholarshipScreen> createState() => _ScholarshipScreenState();
}

class _ScholarshipScreenState extends State<ScholarshipScreen> {
  String selectedType = 'Tous';

  final List<String> types = ['Tous', 'National', 'International'];

  final List<Map<String, dynamic>> scholarships = [
    {
      'titre': 'Bourse Excellence France',
      'organisme': 'Ambassade de France',
      'montant': '10 000 €/an',
      'date_limite': '2024-07-15',
      'type': 'International',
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
      'type': 'National',
      'description': 'Bourse pour étudiants algériens en master.',
      'criteres': 'Licence validée, dossier académique solide.',
      'documents': 'Diplôme, relevés, lettre de motivation.',
      'contact': 'contact@mesrs.dz',
      'lien': 'https://mesrs.dz/bourses',
      'image':
          'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=400&q=80',
    },
    {
      'titre': 'Bourse Excellence USA',
      'organisme': 'Ambassade des USA',
      'montant': '12 000 \/an',
      'date_limite': '2024-09-01',
      'type': 'International',
      'description': 'Bourse pour étudier aux États-Unis.',
      'criteres':
          'Excellence académique, admission dans une université américaine.',
      'documents': 'Relevés de notes, lettre de motivation, CV.',
      'contact': 'usa.bourses@email.com',
      'lien': 'https://usa-bourses.com',
      'image':
          'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
    },
    {
      'titre': 'Bourse Nationale Doctorat',
      'organisme': 'Ministère de l’Enseignement Supérieur',
      'montant': '700 000 DA/an',
      'date_limite': '2024-10-01',
      'type': 'National',
      'description': 'Bourse pour doctorants algériens.',
      'criteres': 'Master validé, projet de recherche.',
      'documents': 'Diplôme, relevés, projet de recherche.',
      'contact': 'doctorat@mesrs.dz',
      'lien': 'https://mesrs.dz/doctorat',
      'image':
          'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filtered = scholarships.where((b) {
      if (selectedType == 'Tous') return true;
      return b['type'] == selectedType;
    }).toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Bourses d\'étude',
        showLogo: false, // N'affiche pas le logo, uniquement le titre
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: types
                  .map(
                    (type) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4.0,
                        vertical: 8.0,
                      ),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: selectedType == type,
                        onSelected: (_) => setState(() => selectedType = type),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final bourse = filtered[i];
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
          ),
        ],
      ),
    );
  }
}
