import 'package:flutter/material.dart';

class JobFormationsScreen extends StatelessWidget {
  final String job;
  final List<String> formations;
  const JobFormationsScreen({
    Key? key,
    required this.job,
    required this.formations,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formations pour $job'), centerTitle: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: formations.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, i) {
          return ListTile(
            leading: Icon(Icons.school, color: Theme.of(context).primaryColor),
            title: Text(formations[i]),
          );
        },
      ),
    );
  }
}
