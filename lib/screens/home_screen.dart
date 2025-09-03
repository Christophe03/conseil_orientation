import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:conseil_orientation/widgets/adaptive_image.dart';
import 'package:conseil_orientation/widgets/custom_app_bar.dart';

import 'package:conseil_orientation/screens/eligibility_calculator_screen.dart';
import 'package:conseil_orientation/screens/about_screen.dart';
import 'package:conseil_orientation/screens/post_bac_guide_screen.dart';
import 'package:conseil_orientation/screens/formation_detail_screen.dart';

import 'package:conseil_orientation/screens/settings_screen.dart';
import 'package:conseil_orientation/screens/demande_bourse_screen.dart';
import 'package:conseil_orientation/screens/university_screen.dart';
import 'package:conseil_orientation/screens/user_guide_screen.dart';
import 'package:conseil_orientation/screens/join_us_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  Future<List<dynamic>> _loadDomaines() async {
    final String data = await rootBundle.loadString('lib/data/licence.json');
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
                padding: const EdgeInsets.symmetric(
                  vertical: 12.0,
                  horizontal: 16.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Stories',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('Stories'),
                            content: Text(
                              'Fonctionnalité en cours de développement.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('OK'),
                              ),
                            ],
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
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(story['title']),
                            content: Text(
                              story['description'] ??
                                  'Aucune description disponible.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('Fermer'),
                              ),
                            ],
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
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: AdaptiveImage(
                                imageUrl: story['image'],
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                placeholder: Container(
                                  color: Colors.grey[200],
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: Container(
                                  color: Colors.grey[200],
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 40,
                                    color: Colors.grey[400],
                                  ),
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
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.favorite,
                                        size: 12,
                                        color: Colors.red,
                                      ),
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
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('Actualités'),
                            content: Text(
                              'Fonctionnalité en cours de développement.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('OK'),
                              ),
                            ],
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
                itemCount: posts.length > 2
                    ? 2
                    : posts.length, // Limiter à 2 posts sur la page d'accueil
                itemBuilder: (context, index) {
                  final post = posts[index] as Map<String, dynamic>;
                  return Card(
                    margin: EdgeInsets.only(bottom: 16),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(post['title'] ?? 'Post'),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Auteur : ${post['author'] ?? 'Anonyme'}',
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Date : ${post['date'] ?? 'Non spécifiée'}',
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Contenu : ${post['content'] ?? 'Aucun contenu disponible'}',
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('Fermer'),
                              ),
                            ],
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
                                  backgroundColor: Theme.of(
                                    context,
                                  ).primaryColor.withOpacity(0.2),
                                  child: Icon(
                                    Icons.school,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      post['author'] ?? '',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      post['date'] ?? '',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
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
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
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
                                    Icon(
                                      Icons.favorite,
                                      size: 16,
                                      color: Colors.red,
                                    ),
                                    SizedBox(width: 4),
                                    Text('${post['likes'] ?? 0}'),
                                    SizedBox(width: 16),
                                    Icon(
                                      Icons.comment,
                                      size: 16,
                                      color: Colors.blue,
                                    ),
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
    return FutureBuilder<List<dynamic>>(
      future: _loadDomaines(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erreur de chargement des domaines'));
        } else {
          final domaines = snapshot.data!;
          return _DomainesNavigator(domaines: domaines);
        }
      },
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
                  domaine['nom'],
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
    final colorScheme = Theme.of(context).colorScheme;
    final isWide = MediaQuery.of(context).size.width >= 900;
    final List<Widget> _pages = [
      _buildDomainesGridContent(),
      EligibilityCalculatorScreen(),
      UniversityScreen(),
    ];

    return isWide
        ? Scaffold(
            backgroundColor: colorScheme.background,
            appBar: CustomAppBar(
              title: '',
              showTitle: false,
              centerTitle: true,
            ),
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.category),
                      label: Text('Domaines'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.calculate),
                      label: Text('Calcul d\'éligibilité bourse'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.apartment),
                      label: Text('Université'),
                    ),
                  ],
                ),
                VerticalDivider(width: 1),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
          )
        : Scaffold(
            backgroundColor: colorScheme.background,
            appBar: CustomAppBar(
              leading: Builder(
                builder: (context) => IconButton(
                  icon: Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
              showTitle: false,
              title: '',
              centerTitle: true,
              actions: [
                IconButton(
                  icon: Icon(Icons.help_outline),
                  tooltip: 'Guide utilisateur',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => UserGuideScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
            drawer: Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(color: colorScheme.primary),
                    child: Center(
                      child: Image.asset(
                        'assets/images/app_icon_blanc.png',
                        height: 120,
                        width: 120,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  ListTile(
                    leading: Icon(Icons.request_page),
                    title: Text('Demande de bourse'),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DemandeDeBourseScreen(),
                        ),
                      );
                    },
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
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => SettingsScreen()),
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.school),
                    title: Text('Que faire après le BAC'),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => PostBacGuideScreen()),
                      );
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
                    leading: Icon(Icons.people),
                    title: Text('Nous Rejoindre'),
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (_) => JoinUsScreen()));
                    },
                  ),
                  Divider(),
                  ListTile(
                    title: Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        color: colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            body: _pages[_selectedIndex],
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: Offset(0, -10),
                  ),
                ],
              ),
              child: SafeArea(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(
                        0,
                        'Domaines',
                        Icons.category_rounded,
                        colorScheme,
                      ),
                      _buildNavItem(
                        1,
                        'Calcul d\'éligibilité',
                        Icons.calculate_rounded,
                        colorScheme,
                      ),
                      _buildNavItem(
                        2,
                        'Université',
                        Icons.account_balance_rounded,
                        colorScheme,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
  }

  // Méthode pour construire un élément de la barre de navigation
  Widget _buildNavItem(
    int index,
    String label,
    IconData icon,
    ColorScheme colorScheme,
  ) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 20 : 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurface.withOpacity(0.6),
              size: isSelected ? 28 : 24,
            ),
            if (isSelected) ...[
              SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Classes pour la navigation des domaines
class _DomainesNavigator extends StatefulWidget {
  final List<dynamic> domaines;
  const _DomainesNavigator({required this.domaines});

  @override
  State<_DomainesNavigator> createState() => _DomainesNavigatorState();
}

class _DomainesNavigatorState extends State<_DomainesNavigator>
    with TickerProviderStateMixin {
  Map<String, dynamic>? selectedDomaine;
  Map<String, dynamic>? selectedSubdomain;
  Map<String, dynamic>? selectedLicence;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Color _getGradientColor(String? iconName) {
    switch (iconName) {
      case 'computer':
      case 'code':
      case 'router':
        return Color(0xFF667eea);
      case 'biotech':
      case 'science':
        return Color(0xFFf093fb);
      case 'engineering':
      case 'build':
        return Color(0xFF4facfe);
      case 'account_balance':
      case 'business':
      case 'euro':
        return Color(0xFF43e97b);
      case 'architecture':
        return Color(0xFFfa709a);
      case 'security':
        return Color(0xFFffecd2);
      case 'terrain':
        return Color(0xFFa8edea);
      case 'local_hospital':
      case 'medical_services':
      case 'healing':
        return Color(0xFFff9a9e);
      case 'electrical_services':
        return Color(0xFFffecd2);
      case 'functions':
        return Color(0xFFa8edea);
      case 'business_center':
        return Color(0xFF43e97b);
      case 'palette':
        return Color(0xFFfa709a);
      case 'gavel':
        return Color(0xFF667eea);
      case 'groups':
        return Color(0xFF4facfe);
      case 'menu_book':
        return Color(0xFFf093fb);
      case 'school':
        return Color(0xFF43e97b);
      case 'mic':
        return Color(0xFFfa709a);
      case 'hotel':
        return Color(0xFFff9a9e);
      case 'sports_soccer':
        return Color(0xFF43e97b);
      case 'eco':
        return Color(0xFF4facfe);
      case 'local_shipping':
        return Color(0xFF667eea);
      case 'checkroom':
        return Color(0xFFf093fb);
      case 'psychology':
        return Color(0xFFfa709a);
      case 'public':
        return Color(0xFF43e97b);
      case 'music_note':
        return Color(0xFFff9a9e);
      default:
        return Color(0xFF667eea);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (selectedLicence != null) {
      return _buildLicenceDetailView(selectedLicence!, colorScheme);
    }
    if (selectedSubdomain != null) {
      return _buildSubdomainView(selectedSubdomain!, colorScheme);
    }
    if (selectedDomaine != null) {
      return _buildSubdomainsView(selectedDomaine!, colorScheme);
    }

    return _buildDomainesView(colorScheme);
  }

  Widget _buildDomainesView(ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.secondary.withOpacity(0.1),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header avec animation
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      'Explorez les',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w300,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      'Domaines d\'étude',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Découvrez les spécialisations qui vous correspondent',
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onSurface.withOpacity(0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            // Grille des domaines avec animation
            Expanded(
              child: SlideTransition(
                position: _slideAnimation,
                child: GridView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 600
                        ? 3
                        : 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85, // Augmenté pour plus d'espace
                  ),
                  itemCount: widget.domaines.length,
                  itemBuilder: (context, index) {
                    final domaine = widget.domaines[index];
                    return _buildDomaineCard(domaine, index, colorScheme);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDomaineCard(
    Map<String, dynamic> domaine,
    int index,
    ColorScheme colorScheme,
  ) {
    final icon = _getIconFromString(domaine['icon']);
    final gradientColor = _getGradientColor(domaine['icon']);

    return AnimatedBuilder(
      animation: _fadeController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => selectedDomaine = domaine),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.shadow.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icône avec gradient
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  gradientColor,
                                  gradientColor.withOpacity(0.7),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: gradientColor.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Icon(icon, color: Colors.white, size: 28),
                          ),

                          SizedBox(height: 16),

                          // Nom du domaine
                          Flexible(
                            child: Text(
                              domaine['nom'],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: colorScheme.onSurface,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          SizedBox(height: 4),

                          // Nombre de sous-domaines
                          Text(
                            '${domaine['subdomains'].length} spécialisations',
                            style: TextStyle(
                              fontSize: 11,
                              color: colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubdomainsView(
    Map<String, dynamic> domaine,
    ColorScheme colorScheme,
  ) {
    final subdomains = domaine['subdomains'] as List<dynamic>? ?? [];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.secondary.withOpacity(0.1),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                    onPressed: () => setState(() => selectedDomaine = null),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          domaine['nom'],
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          'Sous-domaines disponibles',
                          style: TextStyle(
                            fontSize: 16,
                            color: colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Liste des sous-domaines
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: subdomains.length,
                itemBuilder: (context, index) {
                  final subdomain = subdomains[index];
                  return _buildSubdomainCard(subdomain, index, colorScheme);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubdomainCard(
    Map<String, dynamic> subdomain,
    int index,
    ColorScheme colorScheme,
  ) {
    final licences = subdomain['licences'] as List<dynamic>? ?? [];

    return AnimatedBuilder(
      animation: _fadeController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => selectedSubdomain = subdomain),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.shadow.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        children: [
                          // Icône
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF4facfe),
                                  Color(0xFF4facfe).withOpacity(0.7),
                                ],
                              ),
                            ),
                            child: Icon(
                              Icons.category,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),

                          SizedBox(width: 16),

                          // Contenu
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  subdomain['nom'] ?? '',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onSurface,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '${licences.length} licences disponibles',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: colorScheme.onSurface.withOpacity(
                                      0.6,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward_ios,
                            color: colorScheme.onSurface.withOpacity(0.4),
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubdomainView(
    Map<String, dynamic> subdomain,
    ColorScheme colorScheme,
  ) {
    final licences = subdomain['licences'] as List<dynamic>? ?? [];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.secondary.withOpacity(0.1),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                    onPressed: () => setState(() => selectedSubdomain = null),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subdomain['nom'],
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Licences disponibles',
                          style: TextStyle(
                            fontSize: 16,
                            color: colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Liste des licences
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: licences.length,
                itemBuilder: (context, index) {
                  final licence = licences[index];
                  return _buildLicenceCard(licence, index, colorScheme);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenceCard(
    Map<String, dynamic> licence,
    int index,
    ColorScheme colorScheme,
  ) {
    return AnimatedBuilder(
      animation: _fadeController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => selectedLicence = licence),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.shadow.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        children: [
                          // Icône
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF43e97b),
                                  Color(0xFF43e97b).withOpacity(0.7),
                                ],
                              ),
                            ),
                            child: Icon(
                              Icons.school,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),

                          SizedBox(width: 16),

                          // Contenu
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  licence['nom'] ?? '',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onSurface,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4),
                                if (licence['description'] != null)
                                  Text(
                                    licence['description'],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: colorScheme.onSurface.withOpacity(
                                        0.6,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward_ios,
                            color: colorScheme.onSurface.withOpacity(0.4),
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLicenceDetailView(
    Map<String, dynamic> licence,
    ColorScheme colorScheme,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary.withOpacity(0.1),
            colorScheme.secondary.withOpacity(0.1),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                    onPressed: () => setState(() => selectedLicence = null),
                  ),
                  Expanded(
                    child: Text(
                      licence['nom'] ?? 'Détail Licence',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            // Contenu détaillé
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (licence['description'] != null) ...[
                        _buildDetailSection(
                          'Description',
                          Icons.description,
                          licence['description'],
                          Color(0xFF667eea),
                          colorScheme,
                        ),
                        SizedBox(height: 24),
                      ],
                      if (licence['debouche'] != null) ...[
                        _buildDetailSection(
                          'Débouchés',
                          Icons.work,
                          null,
                          Color(0xFF43e97b),
                          colorScheme,
                          debouches: licence['debouche'],
                        ),
                        SizedBox(height: 24),
                      ],
                      if (licence['condition_acces'] != null) ...[
                        _buildDetailSection(
                          'Conditions d\'accès',
                          Icons.verified,
                          null,
                          Color(0xFFfa709a),
                          colorScheme,
                          conditions: licence['condition_acces'],
                        ),
                        SizedBox(height: 24),
                      ],
                      if (licence['etablissement'] != null) ...[
                        _buildDetailSection(
                          'Établissements',
                          Icons.apartment,
                          null,
                          Color(0xFF4facfe),
                          colorScheme,
                          etablissements: licence['etablissement'],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(
    String title,
    IconData icon,
    String? content,
    Color color,
    ColorScheme colorScheme, {
    List<dynamic>? debouches,
    List<dynamic>? conditions,
    List<dynamic>? etablissements,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        if (content != null)
          Text(
            content,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: colorScheme.onSurface,
            ),
          ),
        if (debouches != null)
          ...debouches.map((d) => _buildDeboucheCard(d, colorScheme)),
        if (conditions != null)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: conditions.map((c) => _buildConditionChip(c)).toList(),
          ),
        if (etablissements != null)
          ...etablissements.map((e) => _buildEtablissementCard(e, colorScheme)),
      ],
    );
  }

  Widget _buildDeboucheCard(
    Map<String, dynamic> debouche,
    ColorScheme colorScheme,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Color(0xFF43e97b),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  debouche['job'] ?? '',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: colorScheme.onSurface,
                    height: 1.4,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
                if (debouche['detail'] != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    debouche['detail'],
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.onSurface.withOpacity(0.7),
                      height: 1.3,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConditionChip(String condition) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFFfa709a).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFFfa709a).withOpacity(0.3)),
      ),
      child: Text(
        condition,
        style: TextStyle(color: Color(0xFFfa709a), fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildEtablissementCard(
    String etablissement,
    ColorScheme colorScheme,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outline.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.apartment, color: Color(0xFF4facfe), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              etablissement,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconFromString(String? iconName) {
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
}
