import 'package:flutter/material.dart';

class JobDetailScreen extends StatelessWidget {
  final String nom;
  final String description;
  final List<String> formations;
  const JobDetailScreen({
    Key? key,
    required this.nom,
    required this.description,
    required this.formations,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nom), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nom,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            Text(
              'Formations à suivre :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 8),
            ...formations.map(
              (f) => ListTile(
                leading: Icon(
                  Icons.school,
                  color: Theme.of(context).primaryColor,
                ),
                title: Text(f),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
