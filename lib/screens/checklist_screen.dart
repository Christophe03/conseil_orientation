import 'package:flutter/material.dart';

class ChecklistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Checklist'), centerTitle: true),
      body: Center(child: Text('Liste des étapes à suivre et rappels.')),
    );
  }
}
