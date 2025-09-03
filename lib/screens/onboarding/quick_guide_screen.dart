import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:conseil_orientation/theme_provider.dart';
import 'package:provider/provider.dart';
import '../home_screen.dart';

class QuickGuideScreen extends StatefulWidget {
  const QuickGuideScreen({Key? key}) : super(key: key);

  @override
  State<QuickGuideScreen> createState() => _QuickGuideScreenState();
}

class _QuickGuideScreenState extends State<QuickGuideScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<GuideFeature> _features = [
    GuideFeature(
      title: "Domaines d'Études",
      subtitle: "Explorez les filières",
      description:
          "Découvrez tous les domaines d'études disponibles et trouvez celui qui vous correspond le mieux.",
      icon: Icons.category,
      color: Color(0xFF4CAF50),
      tips: [
        "Parcourez les domaines par catégorie",
        "Consultez les détails de chaque formation",
        "Découvrez les débouchés professionnels",
      ],
    ),
    GuideFeature(
      title: "Bourses d'Études",
      subtitle: "Trouvez votre financement",
      description:
          "Explorez notre base de données de plus de 1000 bourses et trouvez celles qui correspondent à votre profil.",
      icon: Icons.school,
      color: Color(0xFFFF9800),
      tips: [
        "Utilisez les filtres pour affiner votre recherche",
        "Sauvegardez les bourses qui vous intéressent",
        "Activez les notifications pour ne rien manquer",
      ],
    ),
    GuideFeature(
      title: "Domaines d'Études",
      subtitle: "Explorez les possibilités",
      description:
          "Découvrez les différentes filières d'études, leurs débouchés et les formations disponibles.",
      icon: Icons.explore,
      color: Color(0xFF2196F3),
      tips: [
        "Consultez les fiches détaillées de chaque domaine",
        "Comparez les formations et leurs spécificités",
        "Découvrez les métiers associés",
      ],
    ),
    GuideFeature(
      title: "Profil Personnel",
      subtitle: "Personnalisez votre expérience",
      description:
          "Gérez votre profil, vos préférences et suivez votre progression dans votre parcours d'orientation.",
      icon: Icons.person,
      color: Color(0xFF9C27B0),
      tips: [
        "Mettez à jour régulièrement vos informations",
        "Consultez vos statistiques d'utilisation",
        "Personnalisez les notifications",
      ],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextFeature() {
    if (_currentIndex < _features.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeGuide();
    }
  }

  void _previousFeature() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipGuide() {
    _completeGuide();
  }

  Future<void> _completeGuide() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('quick_guide_completed', true);

    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Color(0xFF121212) : Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: _previousFeature,
        ),
        title: Text(
          'Guide Rapide',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _skipGuide,
            child: Text(
              'Passer',
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: List.generate(_features.length, (index) {
                  return Expanded(
                    child:
                        Container(
                          height: 4,
                          margin: EdgeInsets.only(
                            right: index < _features.length - 1 ? 8 : 0,
                          ),
                          decoration: BoxDecoration(
                            color: index <= _currentIndex
                                ? _features[_currentIndex].color
                                : (isDark ? Colors.white24 : Colors.black12),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ).animate().scale(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),
                  );
                }),
              ),
            ),

            // Feature Content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: _features.length,
                itemBuilder: (context, index) {
                  return _buildFeatureCard(_features[index]);
                },
              ),
            ),

            // Navigation Buttons
            Container(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  if (_currentIndex > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousFeature,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(
                            color: _features[_currentIndex].color,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Précédent',
                          style: TextStyle(
                            color: _features[_currentIndex].color,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                  if (_currentIndex > 0) SizedBox(width: 16),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: _nextFeature,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _features[_currentIndex].color,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: Text(
                        _currentIndex == _features.length - 1
                            ? 'Commencer'
                            : 'Suivant',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(GuideFeature feature) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          // Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: feature.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(feature.icon, size: 60, color: feature.color),
          ).animate().scale(
            duration: Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 32),

          // Title
          Text(
                feature.title,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 200),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 200),
              ),

          SizedBox(height: 8),

          // Subtitle
          Text(
                feature.subtitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: feature.color,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 400),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 400),
              ),

          SizedBox(height: 24),

          // Description
          Text(
                feature.description,
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white70 : Colors.black54,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 600),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 600),
              ),

          SizedBox(height: 32),

          // Tips Section
          Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.white24 : Colors.black12,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lightbulb, color: feature.color, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Conseils d\'utilisation',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),

                    ...feature.tips
                        .map(
                          (tip) => Padding(
                            padding: EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin: EdgeInsets.only(top: 8, right: 12),
                                  decoration: BoxDecoration(
                                    color: feature.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    tip,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black54,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ],
                ),
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 800),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 800),
              ),
        ],
      ),
    );
  }
}

class GuideFeature {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> tips;

  GuideFeature({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.tips,
  });
}
