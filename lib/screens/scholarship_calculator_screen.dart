import 'package:flutter/material.dart';

class ScholarshipCalculatorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Simulateur de Bourse'), centerTitle: true),
      body: Center(child: Text('Simulateur d’éligibilité aux bourses.')),
    );
  }
}
