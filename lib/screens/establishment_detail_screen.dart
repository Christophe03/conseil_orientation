import 'package:flutter/material.dart';

class EstablishmentDetailScreen extends StatelessWidget {
  final Map<String, dynamic> establishment;
  const EstablishmentDetailScreen({Key? key, required this.establishment})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(establishment['nom'] ?? 'Détail Établissement'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ListTile(
              leading: Icon(Icons.apartment),
              title: Text('Type'),
              subtitle: Text(establishment['type'] ?? ''),
            ),
            if (establishment['domaine'] != null)
              ListTile(
                leading: Icon(Icons.category),
                title: Text('Domaine'),
                subtitle: Text(establishment['domaine']),
              ),
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Adresse'),
              subtitle: Text(establishment['adresse'] ?? ''),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Contact'),
              subtitle: Text(establishment['contact'] ?? ''),
            ),
            if (establishment['lat'] != null && establishment['lng'] != null)
              ListTile(
                leading: Icon(Icons.map),
                title: Text('Géolocalisation'),
                subtitle: Text(
                  'Lat: ${establishment['lat']}, Lng: ${establishment['lng']}',
                ),
              ),
            if (establishment['distance'] != null)
              ListTile(
                leading: Icon(Icons.directions),
                title: Text('Distance'),
                subtitle: Text(
                  '${establishment['distance'].toStringAsFixed(2)} km',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
