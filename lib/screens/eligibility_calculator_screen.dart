import 'package:flutter/material.dart';

class EligibilityCalculatorScreen extends StatelessWidget {
  const EligibilityCalculatorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calcul d\'éligibilité bourse')),
      body: Center(child: Text('Calcul d\'éligibilité pour la bourse')),
    );
  }
}
