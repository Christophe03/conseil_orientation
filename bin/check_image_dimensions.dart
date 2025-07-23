import 'dart:io';
import 'package:image/image.dart' as img;

void main() async {
  // Vérifier les icônes
  print('\nIcons:');
  await checkImagesInDirectory('assets/icons');
  
  // Vérifier les images
  print('\nImages:');
  await checkImagesInDirectory('assets/images');
  
  // Vérifier les logos
  print('\nLogos:');
  await checkImagesInDirectory('assets/logos');
}

Future<void> checkImagesInDirectory(String directory) async {
  final dir = Directory(directory);
  final entities = await dir.list().toList();
  
  for (var entity in entities) {
    if (entity is File && entity.path.toLowerCase().endsWith('.png')) {
      final bytes = await entity.readAsBytes();
      final image = img.decodeImage(bytes);
      
      if (image != null) {
        print('${entity.path}: ${image.width}x${image.height}');
      } else {
        print('${entity.path}: Impossible de décoder l\'image');
      }
    }
  }
}