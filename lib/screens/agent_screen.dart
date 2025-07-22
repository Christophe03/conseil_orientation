import 'package:flutter/material.dart';

class AgentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Agent Conseil'), centerTitle: true),
      body: Center(child: Text('Posez vos questions à l’agent conseil !')),
    );
  }
}
