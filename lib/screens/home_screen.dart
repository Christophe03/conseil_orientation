import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:conseil_orientation/widgets/adaptive_image.dart';
import 'package:conseil_orientation/widgets/custom_app_bar.dart';
import 'package:conseil_orientation/screens/establishment_screen.dart';
import 'package:conseil_orientation/screens/advisor_screen.dart';
import 'package:conseil_orientation/screens/scholarship_screen.dart';
import 'package:conseil_orientation/screens/internship_screen.dart';
import 'package:conseil_orientation/screens/eligibility_calculator_screen.dart';
import 'package:conseil_orientation/screens/theme_screen.dart';
import 'package:conseil_orientation/screens/language_screen.dart';
import 'package:conseil_orientation/screens/about_screen.dart';
import 'package:conseil_orientation/screens/simulator_screen.dart';
import 'package:conseil_orientation/screens/recommendation_engine_screen.dart';
import 'package:conseil_orientation/screens/blog_screen.dart';
import 'package:conseil_orientation/screens/news_screen.dart';
import 'package:conseil_orientation/screens/events_screen.dart';
import 'package:conseil_orientation/screens/comparator_screen.dart';
import 'package:conseil_orientation/screens/post_bac_guide_screen.dart';
import 'package:conseil_orientation/screens/formation_detail_screen.dart';
import 'package:conseil_orientation/screens/settings_screen.dart';
import 'package:conseil_orientation/screens/profile_screen.dart';
import 'package:conseil_orientation/screens/subdomains_screen.dart';
import 'package:conseil_orientation/screens/news_detail_screen.dart';
import 'package:conseil_orientation/screens/news_reels_screen.dart';
import 'package:conseil_orientation/screens/notification_screen.dart';
import 'package:conseil_orientation/screens/theme_screen.dart';
import 'package:conseil_orientation/screens/story_detail_screen.dart';
import 'package:conseil_orientation/screens/stories_list_screen.dart';
import 'package:conseil_orientation/screens/post_detail_screen.dart';
import 'package:conseil_orientation/screens/jobs_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  Future<List<dynamic>> _loadDomaines() async {
    final String data = await rootBundle.loadString('lib/data/domaines.json');
    return json.decode(data);
  }
  
  Future<Map<String, dynamic>> _loadHomeData() async {
    final String data = await rootBundle.loadString('lib/data/home_data.json');
    return json.decode(data);
  }

  IconData? _getIconFromString(String iconName) {
    switch (iconName) {
      case 'computer':
        return Icons.computer;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'business_center':
        return Icons.business_center;
      case 'palette':
        return Icons.palette;
      case 'gavel':
        return Icons.gavel;
      case 'engineering':
        return Icons.engineering;
      case 'groups':
        return Icons.groups;
      case 'account_balance':
        return Icons.account_balance;
      case 'menu_book':
        return Icons.menu_book;
      case 'functions':
        return Icons.functions;
      case 'science':
        return Icons.science;
      case 'biotech':
        return Icons.biotech;
      case 'architecture':
        return Icons.architecture;
      case 'school':
        return Icons.school;
      case 'mic':
        return Icons.mic;
      case 'hotel':
        return Icons.hotel;
      case 'sports_soccer':
        return Icons.sports_soccer;
      case 'eco':
        return Icons.eco;
      case 'local_shipping':
        return Icons.local_shipping;
      case 'checkroom':
        return Icons.checkroom;
      case 'psychology':
        return Icons.psychology;
      case 'public':
        return Icons.public;
      case 'music_note':
        return Icons.music_note;
      default:
        return Icons.help_outline;
    }
  }

  Widget _buildHomeContent() {
    return FutureBuilder<Map<String, dynamic>>(
      future: _loadHomeData(),
      builder: (BuildContext context, AsyncSnapshot<Map<String, dynamic>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erreur de chargement des données'));
        } else if (!snapshot.hasData) {
          return Center(child: Text('Aucune donnée disponible'));
        }
        
        final homeData = snapshot.data!;
        final stories = homeData['stories'] as List;
        final posts = homeData['posts'] as List;
        
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Stories (style Facebook/WhatsApp)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Stories',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => StoriesListScreen(
                              stories: List<Map<String, dynamic>>.from(stories),
                            ),
                          ),
                        );
                      },
                      child: Text('Voir plus'),
                    ),
                  ],
                ),
              ),
              
              // Liste horizontale des stories
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: stories.length,
                  itemBuilder: (context, index) {
                    final story = stories[index] as Map<String, dynamic>;
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => StoryDetailScreen(story: story),
                          ),
                        );
                      },
                      child: Container(
                        width: 110,
                        margin: EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image de la story
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              child: AdaptiveImage(
                                imageUrl: story['image'],
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                placeholder: Container(
                                  color: Colors.grey[200],
                                  child: Center(child: CircularProgressIndicator()),
                                ),
                                errorWidget: Container(
                                  color: Colors.grey[200],
                                  child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey[400]),
                                ),
                              ),
                            ),
                            // Titre de la story
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    story['title'],
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Icon(Icons.favorite, size: 12, color: Colors.red),
                                      SizedBox(width: 4),
                                      Text(
                                        '${story['likes']}',
                                        style: TextStyle(fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              Divider(height: 24),
              
              // Section Posts
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Actualités',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => NewsScreen(),
                          ),
                        );
                      },
                      child: Text('Voir tout'),
                    ),
                  ],
                ),
              ),
              
              // Liste des posts
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: posts.length > 2 ? 2 : posts.length, // Limiter à 2 posts sur la page d'accueil
                itemBuilder: (context, index) {
                  final post = posts[index] as Map<String, dynamic>;
                  return Card(
                    margin: EdgeInsets.only(bottom: 16),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PostDetailScreen(post: post),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // En-tête du post
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.2),
                                  child: Icon(Icons.school, color: Theme.of(context).primaryColor),
                                ),
                                SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      post['author'] ?? '',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      post['date'] ?? '',
                                      style: TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          // Image du post
                          if (post['image'] != null)
                            Image.network(
                              post['image'],
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          
                          // Contenu du post
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  post['title'] ?? '',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  post['content'] ?? '',
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(Icons.favorite, size: 16, color: Colors.red),
                                    SizedBox(width: 4),
                                    Text('${post['likes'] ?? 0}'),
                                    SizedBox(width: 16),
                                    Icon(Icons.comment, size: 16, color: Colors.blue),
                                    SizedBox(width: 4),
                                    Text('${post['comments'] ?? 0}'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildDomainesGridContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'Domaines de formation',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: _loadDomaines(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Erreur de chargement des domaines'));
              } else {
                final domaines = snapshot.data!;
                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: domaines.length,
                  itemBuilder: (context, index) {
                    final domaine = domaines[index];
                    return GestureDetector(
                      onTap: () {
                        final subdomains = domaine['subdomains'] ?? [];
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => SubdomainsScreen(
                              domaine: domaine['name'],
                              subdomains: List<String>.from(subdomains),
                            ),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _getIconFromString(domaine['icon']),
                              size: 38,
                              color: Theme.of(context).primaryColor,
                            ),
                            SizedBox(height: 10),
                            Text(
                              domaine['name'],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }


  Widget _buildDomainesListContent() {
    return FutureBuilder<List<dynamic>>(
      future: _loadDomaines(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erreur de chargement des domaines'));
        } else {
          final domaines = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: domaines.length,
            separatorBuilder: (_, __) => Divider(),
            itemBuilder: (context, index) {
              final domaine = domaines[index];
              return ListTile(
                leading: Icon(
                  _getIconFromString(domaine['icon']),
                  color: Theme.of(context).primaryColor,
                ),
                title: Text(
                  domaine['name'],
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                onTap: () {},
              );
            },
          );
        }
      },
    );
  }

  Widget _buildProfileContent() {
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
    return Center(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildHomeContent(),
      EstablishmentScreen(),
      AdvisorScreen(),
      ScholarshipScreen(),
      InternshipScreen(),
      _buildDomainesGridContent(),
    ];

    return Scaffold(
      appBar: CustomAppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        showTitle: false, // Affiche uniquement le logo sans titre
        title: '',
        centerTitle: true,
        actions: [
          if (_selectedIndex == 0) ...[
            IconButton(
              icon: Icon(Icons.notifications),
              tooltip: 'Notifications',
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => NotificationScreen()));
              },
            ),
            IconButton(
              icon: Icon(Icons.work_outline),
              tooltip: 'Métiers & Débouchés',
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => JobsScreen()));
              },
            ),
          ],
          IconButton(
            icon: Icon(Icons.account_circle),
            tooltip: 'Profil',
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProfileScreen()));
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.calculate),
              title: Text('Calcul d\'éligibilité bourse'),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => EligibilityCalculatorScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Paramétrage'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => SettingsScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.color_lens),
              title: Text('Thème'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => ThemeScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.language),
              title: Text('Langues'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => LanguageScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('À propos'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => AboutScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.school),
              title: Text('Que faire après le BAC'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => PostBacGuideScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.timeline),
              title: Text('Simulateur de parcours'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => SimulatorScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.recommend),
              title: Text('Moteur de recommandation'),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => RecommendationEngineScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.article),
              title: Text('Blog éducatif'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => BlogScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.newspaper),
              title: Text('Actualités scolaires et universitaires'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => NewsScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.event),
              title: Text('Évènements à venir'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => EventsScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.compare),
              title: Text('Comparateur d’établissements'),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => ComparatorScreen()));
              },
            ),
            ListTile(
              leading: Icon(Icons.menu_book),
              title: Text('Fiches de formations'),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => FormationDetailScreen()),
                );
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Déconnexion'),
              onTap: () {
                // Action de déconnexion à implémenter
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              title: Text(
                'Version 1.0.0',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Theme.of(context).primaryColor,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.apartment),
            label: 'Établissements',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin),
            label: 'Conseiller',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Bourses'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Stages'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Domaines',
          ),
        ],
      ),
    );
  }
}

