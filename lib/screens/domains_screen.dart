import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'specializations_screen.dart';

class DomainsScreen extends StatefulWidget {
  @override
  _DomainsScreenState createState() => _DomainsScreenState();
}

class _DomainsScreenState extends State<DomainsScreen>
    with TickerProviderStateMixin {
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

  Future<List<dynamic>> _loadDomaines() async {
    final String data = await rootBundle.loadString('lib/data/licence.json');
    return json.decode(data);
  }

  IconData? _getIconFromString(String iconName) {
    switch (iconName) {
      case 'computer':
        return Icons.computer;
      case 'biotech':
        return Icons.biotech;
      case 'engineering':
        return Icons.engineering;
      case 'account_balance':
        return Icons.account_balance;
      case 'architecture':
        return Icons.architecture;
      case 'build':
        return Icons.build;
      case 'router':
        return Icons.router;
      case 'code':
        return Icons.code;
      case 'security':
        return Icons.security;
      case 'business':
        return Icons.business;
      case 'euro':
        return Icons.euro;
      case 'terrain':
        return Icons.terrain;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'medical_services':
        return Icons.medical_services;
      case 'science':
        return Icons.science;
      case 'healing':
        return Icons.healing;
      case 'electrical_services':
        return Icons.electrical_services;
      case 'functions':
        return Icons.functions;
      default:
        return Icons.school;
    }
  }

  Color _getGradientColor(String iconName) {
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
      default:
        return Color(0xFF667eea);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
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
                        'Découvrez vos',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Domaines d\'étude',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Explorez les différentes spécialisations disponibles',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Liste des domaines avec animation
              Expanded(
                child: FutureBuilder<List<dynamic>>(
                  future: _loadDomaines(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 64,
                              color: Colors.white.withOpacity(0.7),
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Erreur de chargement',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      final domaines = snapshot.data!;
                      return SlideTransition(
                        position: _slideAnimation,
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          itemCount: domaines.length,
                          itemBuilder: (context, index) {
                            final domaine = domaines[index];
                            return _buildDomainCard(domaine, index);
                          },
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDomainCard(Map<String, dynamic> domaine, int index) {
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
              margin: EdgeInsets.only(bottom: 16),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _navigateToSpecializations(domaine),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.95),
                          Colors.white.withOpacity(0.85),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Row(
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

                          SizedBox(width: 20),

                          // Contenu textuel
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  domaine['nom'],
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[800],
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '${domaine['subdomains'].length} spécialisations',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Flèche avec animation
                          AnimatedContainer(
                            duration: Duration(milliseconds: 200),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.grey[400],
                              size: 16,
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

  void _navigateToSpecializations(Map<String, dynamic> domaine) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            SpecializationsScreen(
              domaine: domaine['nom'],
              specializations: domaine['subdomains'],
            ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;

          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: Duration(milliseconds: 400),
      ),
    );
  }
}
