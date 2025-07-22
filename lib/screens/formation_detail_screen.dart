import 'package:flutter/material.dart';

class FormationDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Détail Formation'), centerTitle: true),
      body: Center(child: Text('Informations détaillées sur la formation.')),
    );
  }
}
