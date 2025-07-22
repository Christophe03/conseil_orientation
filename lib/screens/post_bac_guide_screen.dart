import 'package:flutter/material.dart';

class PostBacGuideScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Parcours post-BAC'), centerTitle: true),
      body: Center(child: Text('Guide des démarches après le BAC.')),
    );
  }
}
