import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:conseil_orientation/theme_provider.dart';
import 'package:provider/provider.dart';
import '../home_screen.dart';
import '../../services/onboarding_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animationController;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: "Bienvenue sur\nConseil d'Orientation",
      subtitle: "Votre compagnon intelligent pour un avenir brillant",
      description:
          "Découvrez votre voie idéale grâce à des conseils personnalisés et des ressources complètes.",
      icon: Icons.psychology,
      illustration: "assets/images/onboarding_welcome.svg",
    ),
    OnboardingPage(
      title: "Domaines d'Études\nComplets",
      subtitle: "Exploration guidée des filières",
      description:
          "Explorez tous les domaines d'études disponibles et découvrez les métiers qui vous correspondent.",
      icon: Icons.category,
      illustration: "assets/images/onboarding_domains.svg",
    ),
    OnboardingPage(
      title: "Bourses d'Études\nComplètes",
      subtitle: "Plus de 1000 opportunités",
      description:
          "Trouvez et postulez aux bourses qui correspondent à votre profil et à vos ambitions.",
      icon: Icons.school,
      illustration: "assets/images/onboarding_scholarships.svg",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _animationController.forward();
    _checkOnboardingStatus();
  }

  void _checkOnboardingStatus() async {
    final onboardingCompleted = await OnboardingService.isOnboardingCompleted();

    if (onboardingCompleted) {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);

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
    final primaryColor = themeProvider.primaryColor;

    return Scaffold(
      backgroundColor: isDark ? Color(0xFF121212) : Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text(
                    'Passer',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),

            // Page Content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index], index, primaryColor);
                },
              ),
            ),

            // Bottom Navigation
            _buildBottomNavigation(primaryColor),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page, int index, Color primaryColor) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration Container
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  primaryColor.withOpacity(0.1),
                  primaryColor.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Pattern
                Positioned.fill(
                  child: CustomPaint(
                    painter: BackgroundPatternPainter(primaryColor),
                  ),
                ),
                // Icon
                Icon(page.icon, size: 120, color: primaryColor),
              ],
            ),
          ).animate().scale(
            duration: Duration(milliseconds: 800),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 48),

          // Title
          Text(
                page.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                  height: 1.2,
                ),
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 300),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 300),
              ),

          SizedBox(height: 16),

          // Subtitle
          Text(
                page.subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 500),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 500),
              ),

          SizedBox(height: 24),

          // Description
          Text(
                page.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white70 : Colors.black54,
                  height: 1.6,
                ),
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 700),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 600),
                delay: Duration(milliseconds: 700),
              ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(Color primaryColor) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Container(
      padding: EdgeInsets.all(24.0),
      child: Row(
        children: [
          // Page Indicators
          Row(
            children: List.generate(
              _pages.length,
              (index) =>
                  Container(
                    margin: EdgeInsets.only(right: 8),
                    width: _currentPage == index ? 32 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? primaryColor
                          : (isDark ? Colors.white24 : Colors.black12),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ).animate().scale(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),
            ),
          ),

          Spacer(),

          // Next/Get Started Button
          ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 8,
              shadowColor: primaryColor.withOpacity(0.3),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _currentPage == _pages.length - 1 ? 'Commencer' : 'Suivant',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(width: 8),
                Icon(
                  _currentPage == _pages.length - 1
                      ? Icons.rocket_launch
                      : Icons.arrow_forward,
                  size: 20,
                ),
              ],
            ),
          ).animate().scale(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final String illustration;

  OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.illustration,
  });
}

// Custom painter for background pattern
class BackgroundPatternPainter extends CustomPainter {
  final Color color;

  BackgroundPatternPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw decorative circles
    for (int i = 0; i < 6; i++) {
      final radius = 20.0 + (i * 8.0);
      final center = Offset(
        size.width * 0.2 + (i * 0.1 * size.width),
        size.height * 0.3 + (i * 0.1 * size.height),
      );
      canvas.drawCircle(center, radius, paint);
    }

    // Draw decorative lines
    for (int i = 0; i < 4; i++) {
      final start = Offset(
        size.width * 0.1,
        size.height * 0.6 + (i * 0.1 * size.height),
      );
      final end = Offset(
        size.width * 0.9,
        size.height * 0.6 + (i * 0.1 * size.height),
      );
      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
