import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({Key? key}) : super(key: key);

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  late String selectedMode;
  late String selectedColor;

  final Map<String, Color> colorMap = {
    'Vert': Colors.green,
    'Bleu': Colors.blue,
    'Doré': Color(0xFFFFD700),
    'Vert foncé': Color(0xFF006400),
    'Bleu foncé': Color(0xFF003366),
  };

  @override
  void initState() {
    super.initState();
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    selectedMode = _themeModeToString(themeProvider.themeMode);
    selectedColor = themeProvider.colorName;
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Clair';
      case ThemeMode.dark:
        return 'Sombre';
      default:
        return 'Système';
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Thème'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mode d\'affichage :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            RadioListTile<String>(
              value: 'Clair',
              groupValue: selectedMode,
              title: Text('Clair'),
              onChanged: (val) {
                setState(() => selectedMode = val!);
                themeProvider.setThemeMode(val!);
              },
            ),
            RadioListTile<String>(
              value: 'Sombre',
              groupValue: selectedMode,
              title: Text('Sombre'),
              onChanged: (val) {
                setState(() => selectedMode = val!);
                themeProvider.setThemeMode(val!);
              },
            ),
            RadioListTile<String>(
              value: 'Système',
              groupValue: selectedMode,
              title: Text('Système'),
              onChanged: (val) {
                setState(() => selectedMode = val!);
                themeProvider.setThemeMode(val!);
              },
            ),
            SizedBox(height: 32),
            Text(
              'Couleur principale :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 16,
              children: colorMap.entries
                  .map(
                    (entry) => ChoiceChip(
                      label: Text(entry.key),
                      selected: selectedColor == entry.key,
                      selectedColor: entry.value.withOpacity(0.8),
                      backgroundColor: entry.value.withOpacity(0.3),
                      labelStyle: TextStyle(
                        color: selectedColor == entry.key
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) {
                        setState(() => selectedColor = entry.key);
                        themeProvider.setColor(entry.key);
                      },
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 32),
            Center(
              child: Column(
                children: [
                  Text(
                    'Mode sélectionné : $selectedMode',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Couleur principale : ',
                        style: TextStyle(fontSize: 16),
                      ),
                      CircleAvatar(
                        backgroundColor: colorMap[selectedColor],
                        radius: 12,
                      ),
                      SizedBox(width: 8),
                      Text(selectedColor, style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
