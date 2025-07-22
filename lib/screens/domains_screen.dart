import 'package:flutter/material.dart';

class DomainsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Domaines'), centerTitle: true),
      body: Center(child: Text('Liste des domaines et formations.')),
    );
  }
}
