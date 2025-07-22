import 'package:flutter/material.dart';
import 'internship_detail_screen.dart';

class InternshipScreen extends StatefulWidget {
  const InternshipScreen({Key? key}) : super(key: key);

  @override
  State<InternshipScreen> createState() => _InternshipScreenState();
}

class _InternshipScreenState extends State<InternshipScreen> {
  String search = '';
  String? selectedDomaine;

  final List<String> domaines = [
    'Informatique',
    'Santé',
    'Économie',
    'Droit',
    'Ingénierie',
    'Lettres',
    'Sciences',
  ];

  final List<Map<String, dynamic>> internships = [
    {
      'image':
          'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
      'titre': 'Stage Développeur Flutter',
      'entreprise': 'Tech Innov',
      'ville': 'Alger',
      'domaines': ['Informatique'],
      'profils': ['Licence', 'Master'],
      'email': 'recrutement@techinnov.com',
      'telephone': '021 45 67 89',
      'documents': 'CV, lettre de motivation, portfolio',
      'description': 'Développement d’applications mobiles Flutter.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1503676382389-4809596d5290?auto=format&fit=crop&w=400&q=80',
      'titre': 'Stage Assistant RH',
      'entreprise': 'Groupe RH',
      'ville': 'Oran',
      'domaines': ['Économie', 'Droit'],
      'profils': ['Licence'],
      'email': 'contact@grh.com',
      'telephone': '041 22 33 44',
      'documents': 'CV, lettre de motivation',
      'description': 'Gestion administrative et recrutement.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
      'titre': 'Stage Ingénieur Process',
      'entreprise': 'IndusTech',
      'ville': 'Constantine',
      'domaines': ['Ingénierie', 'Sciences'],
      'profils': ['Master'],
      'email': 'jobs@industech.com',
      'telephone': '031 55 66 77',
      'documents': 'CV, lettre de motivation, relevés de notes',
      'description': 'Optimisation des procédés industriels.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filtered = internships.where((e) {
      if (search.isNotEmpty &&
          !e['titre'].toLowerCase().contains(search.toLowerCase()) &&
          !e['entreprise'].toLowerCase().contains(search.toLowerCase()))
        return false;
      if (selectedDomaine != null &&
          selectedDomaine!.isNotEmpty &&
          !(e['domaines'] as List).contains(selectedDomaine))
        return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Offres de stage')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un stage... (titre ou entreprise)',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (val) => setState(() => search = val),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text('Tous'),
                    selected: selectedDomaine == null,
                    onSelected: (_) => setState(() => selectedDomaine = null),
                  ),
                ),
                ...domaines.map(
                  (d) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(d),
                      selected: selectedDomaine == d,
                      onSelected: (_) => setState(() => selectedDomaine = d),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final stage = filtered[i];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: stage['image'] != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              stage['image'],
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                          )
                        : null,
                    title: Text(stage['titre']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Entreprise : ${stage['entreprise']}'),
                        Text('Ville : ${stage['ville']}'),
                        Text(
                          'Domaines : ${(stage['domaines'] as List).join(", ")}',
                        ),
                        Text(
                          'Profils : ${(stage['profils'] as List).join(", ")}',
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              InternshipDetailScreen(internship: stage),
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
