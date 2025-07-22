import 'package:flutter/material.dart';
import 'dart:math';
import 'establishment_detail_screen.dart';

class EstablishmentScreen extends StatefulWidget {
  const EstablishmentScreen({Key? key}) : super(key: key);

  @override
  State<EstablishmentScreen> createState() => _EstablishmentScreenState();
}

class _EstablishmentScreenState extends State<EstablishmentScreen> {
  String search = '';
  String selectedType = 'Tous';
  String? selectedDomaine;

  final List<String> types = [
    'Tous',
    'Maternelle',
    'Fondamentale',
    'Lycée',
    'Professionnel',
    'Université',
    'Centre de formation',
  ];

  final List<String> domaines = [
    'Sciences',
    'Lettres',
    'Économie',
    'Droit',
    'Informatique',
    'Santé',
    'Ingénierie',
  ];

  // Exemple de données simulées
  final List<Map<String, dynamic>> allEstablishments = [
    {
      'nom': 'Université Alpha',
      'type': 'Université',
      'domaine': 'Informatique',
      'adresse': '123 rue Université',
      'contact': '01 23 45 67 89',
      'lat': 36.75,
      'lng': 3.06,
    },
    {
      'nom': 'Lycée Moderne',
      'type': 'Lycée',
      'adresse': '45 avenue des écoles',
      'contact': '01 98 76 54 32',
      'lat': 36.76,
      'lng': 3.07,
    },
    {
      'nom': 'Centre Pro',
      'type': 'Centre de formation',
      'adresse': '12 zone industrielle',
      'contact': '01 11 22 33 44',
      'lat': 36.74,
      'lng': 3.05,
    },
    {
      'nom': 'Université Beta',
      'type': 'Université',
      'domaine': 'Santé',
      'adresse': '99 boulevard Sud',
      'contact': '01 22 33 44 55',
      'lat': 36.77,
      'lng': 3.08,
    },
    {
      'nom': 'Maternelle Les Petits',
      'type': 'Maternelle',
      'adresse': '5 rue des enfants',
      'contact': '01 55 66 77 88',
      'lat': 36.73,
      'lng': 3.04,
    },
  ];

  // Position simulée de l'utilisateur (Alger)
  final double userLat = 36.75;
  final double userLng = 3.06;

  double _distance(double lat1, double lng1, double lat2, double lng2) {
    // Calcul simple (pas géodésique précis)
    final dx = lat1 - lat2;
    final dy = lng1 - lng2;
    return sqrt(dx * dx + dy * dy) * 111; // ~111km par degré
  }

  @override
  Widget build(BuildContext context) {
    // Filtrage
    List<Map<String, dynamic>> filtered = allEstablishments.where((e) {
      if (search.isNotEmpty &&
          !e['nom'].toLowerCase().contains(search.toLowerCase()))
        return false;
      if (selectedType != 'Tous' && e['type'] != selectedType) return false;
      if (selectedType == 'Université' &&
          selectedDomaine != null &&
          selectedDomaine!.isNotEmpty) {
        if (e['domaine'] != selectedDomaine) return false;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Établissements')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un établissement...',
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
              children: types
                  .map(
                    (type) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: selectedType == type,
                        onSelected: (_) => setState(() {
                          selectedType = type;
                          selectedDomaine = null;
                        }),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          if (selectedType == 'Université')
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: DropdownButton<String>(
                hint: Text('Filtrer par domaine'),
                value: selectedDomaine,
                items: domaines
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (val) => setState(() => selectedDomaine = val),
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final e = filtered[i];
                final distance = _distance(
                  userLat,
                  userLng,
                  e['lat'],
                  e['lng'],
                );
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(e['nom']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Adresse : ${e['adresse']}'),
                        Text('Contact : ${e['contact']}'),
                        if (e['type'] == 'Université' && e['domaine'] != null)
                          Text('Domaine : ${e['domaine']}'),
                        Text('Distance : ${distance.toStringAsFixed(2)} km'),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.location_on,
                        color: Theme.of(context).primaryColor,
                      ),
                      onPressed: () {
                        // Ici tu pourrais ouvrir une carte avec la position
                      },
                    ),
                    onTap: () {
                      final details = Map<String, dynamic>.from(e);
                      details['distance'] = distance;
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              EstablishmentDetailScreen(establishment: details),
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
