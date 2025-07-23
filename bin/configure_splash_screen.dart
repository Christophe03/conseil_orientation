import 'dart:io';
import 'dart:convert';

void main() async {
  // Ajouter flutter_native_splash au pubspec.yaml
  await addFlutterNativeSplashToPubspec();
  
  // Exécuter flutter pub get
  await runCommand('flutter', ['pub', 'get']);
  
  // Créer le fichier de configuration pour flutter_native_splash
  await createSplashConfig();
  
  // Exécuter flutter pub run flutter_native_splash:create
  await runCommand('flutter', ['pub', 'run', 'flutter_native_splash:create']);
  
  print('\nConfiguration du splash screen terminée avec succès!');
}

Future<void> addFlutterNativeSplashToPubspec() async {
  final pubspecFile = File('pubspec.yaml');
  final pubspecContent = await pubspecFile.readAsString();
  
  // Vérifier si flutter_native_splash est déjà dans le pubspec
  if (pubspecContent.contains('flutter_native_splash:')) {
    print('flutter_native_splash est déjà dans le pubspec.yaml');
    return;
  }
  
  // Ajouter flutter_native_splash aux dépendances de développement
  final updatedContent = pubspecContent.replaceFirst(
    'dev_dependencies:\n  flutter_test:\n    sdk: flutter\n  flutter_launcher_icons: ^0.13.1',
    'dev_dependencies:\n  flutter_test:\n    sdk: flutter\n  flutter_launcher_icons: ^0.13.1\n  flutter_native_splash: ^2.3.10'
  );
  
  await pubspecFile.writeAsString(updatedContent);
  print('flutter_native_splash ajouté au pubspec.yaml');
}

Future<void> createSplashConfig() async {
  final configFile = File('flutter_native_splash.yaml');
  final configContent = '''
# Configuration pour flutter_native_splash
flutter_native_splash:
  # Couleur de fond du splash screen
  color: "#FFFFFF"
  
  # Image à afficher au centre du splash screen
  # Utiliser splash_screen.png qui a une dimension de 1563x1563
  image: assets/images/splash_screen.png
  
  # Pour le mode sombre
  color_dark: "#121212"
  image_dark: assets/images/splash_screen_blanc.png
  
  # Plateforme cible
  android: true
  ios: true
  web: false
  
  # Maintenir le splash screen jusqu'à ce que l'application soit chargée
  android_12:
    image: assets/images/splash_screen.png
    icon_background_color: "#FFFFFF"
    image_dark: assets/images/splash_screen_blanc.png
    icon_background_color_dark: "#121212"
''';
  
  await configFile.writeAsString(configContent);
  print('Fichier de configuration flutter_native_splash.yaml créé');
}

Future<void> runCommand(String command, List<String> arguments) async {
  print('\nExécution de la commande: $command ${arguments.join(' ')}');
  
  final result = await Process.run(command, arguments);
  
  print(result.stdout);
  print(result.stderr);
  
  print('Commande terminée avec le code de sortie: ${result.exitCode}');
  
  if (result.exitCode != 0) {
    throw Exception('La commande a échoué avec le code de sortie: ${result.exitCode}');
  }
}