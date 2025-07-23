import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Données simulées pour l'exemple
    final Map<String, dynamic> user = {
      'photo': 'https://randomuser.me/api/portraits/men/32.jpg',
      'nom': 'Ahmed Benali',
      'email': 'ahmed.benali@email.com',
      'telephone': '+213 555 12 34 56',
      'date_naissance': '1999-05-20',
      'sexe': 'Homme',
      'ville': 'Alger',
      'niveau': 'Master 1',
      'domaines': ['Informatique', 'Ingénierie'],
    };
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Profil utilisateur',
        showLogo: false, // N'affiche pas le logo, uniquement le titre
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(user['photo']),
              ),
              SizedBox(height: 16),
              Text(
                user['nom'],
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                user['email'],
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              SizedBox(height: 8),
              ListTile(
                leading: Icon(Icons.phone),
                title: Text('Téléphone'),
                subtitle: Text(user['telephone']),
              ),
              ListTile(
                leading: Icon(Icons.cake),
                title: Text('Date de naissance'),
                subtitle: Text(user['date_naissance']),
              ),
              ListTile(
                leading: Icon(Icons.person),
                title: Text('Sexe'),
                subtitle: Text(user['sexe']),
              ),
              ListTile(
                leading: Icon(Icons.location_city),
                title: Text('Ville'),
                subtitle: Text(user['ville']),
              ),
              ListTile(
                leading: Icon(Icons.school),
                title: Text('Niveau d\'études'),
                subtitle: Text(user['niveau']),
              ),
              ListTile(
                leading: Icon(Icons.category),
                title: Text('Domaines d\'intérêt'),
                subtitle: Text((user['domaines'] as List).join(', ')),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.edit),
                    label: Text('Modifier'),
                    onPressed: () {
                      // Ouvrir un formulaire d'édition
                    },
                  ),
                  SizedBox(width: 12),
                  OutlinedButton.icon(
                    icon: Icon(Icons.lock),
                    label: Text('Changer le mot de passe'),
                    onPressed: () {
                      // Action changer mot de passe
                    },
                  ),
                ],
              ),
              SizedBox(height: 12),
              TextButton.icon(
                icon: Icon(Icons.logout, color: Colors.red),
                label: Text('Déconnexion', style: TextStyle(color: Colors.red)),
                onPressed: () {
                  // Action de déconnexion
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
