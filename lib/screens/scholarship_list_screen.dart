import 'package:flutter/material.dart';

class ScholarshipListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Aides & Exonérations'), centerTitle: true),
      body: Center(child: Text('Liste des aides et exonérations disponibles.')),
    );
  }
}
