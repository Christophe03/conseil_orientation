import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({Key? key}) : super(key: key);

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'Français';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Langues'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choisissez la langue de l’application :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            RadioListTile<String>(
              value: 'Français',
              groupValue: selectedLanguage,
              title: Text('Français'),
              onChanged: (val) {
                setState(() => selectedLanguage = val!);
              },
            ),
            RadioListTile<String>(
              value: 'Anglais',
              groupValue: selectedLanguage,
              title: Text('Anglais'),
              onChanged: (val) {
                setState(() => selectedLanguage = val!);
              },
            ),
            SizedBox(height: 32),
            Center(
              child: Text(
                'Langue sélectionnée : $selectedLanguage',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
