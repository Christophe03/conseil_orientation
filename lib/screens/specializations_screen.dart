import 'package:flutter/material.dart';

class SpecializationsScreen extends StatelessWidget {
  final String domaine;
  final List<dynamic> specializations;
  const SpecializationsScreen({
    Key? key,
    required this.domaine,
    required this.specializations,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Spécialisations de $domaine'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: specializations.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, i) {
          final spec = specializations[i];
          return ListTile(
            title: Text(
              spec['name'],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => UniversitiesScreen(specialization: spec),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class UniversitiesScreen extends StatelessWidget {
  final Map specialization;
  const UniversitiesScreen({Key? key, required this.specialization})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final universites = specialization['universites'] ?? [];
    final debouches = specialization['debouches'] ?? [];
    return Scaffold(
      appBar: AppBar(title: Text(specialization['name']), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Universités',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          ...universites.map<Widget>(
            (u) => Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      u['nom'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    if (u['description'] != null) ...[
                      SizedBox(height: 4),
                      Text(
                        u['description'],
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ],
                    if (u['conditions'] != null) ...[
                      SizedBox(height: 4),
                      Text(
                        'Conditions : ${u['conditions']}',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                    if (u['frais'] != null) ...[
                      SizedBox(height: 4),
                      Text(
                        'Frais : ${u['frais']}',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                    if (u['adresse'] != null) ...[
                      SizedBox(height: 4),
                      Text(
                        'Adresse : ${u['adresse']}',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton.icon(
            icon: Icon(Icons.work_outline),
            label: Text('Voir les débouchés'),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DebouchesScreen(debouches: debouches),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class DebouchesScreen extends StatelessWidget {
  final List debouches;
  const DebouchesScreen({Key? key, required this.debouches}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Débouchés'), centerTitle: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: debouches.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, i) {
          return ListTile(
            leading: Icon(Icons.arrow_right),
            title: Text(debouches[i]),
          );
        },
      ),
    );
  }
}
