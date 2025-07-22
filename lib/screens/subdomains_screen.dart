import 'package:flutter/material.dart';

class SubdomainsScreen extends StatelessWidget {
  final String domaine;
  final List<String> subdomains;
  const SubdomainsScreen({
    Key? key,
    required this.domaine,
    required this.subdomains,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sous-domaines de $domaine'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: subdomains.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, i) {
          return ListTile(
            leading: Icon(Icons.arrow_right),
            title: Text(subdomains[i]),
          );
        },
      ),
    );
  }
}
