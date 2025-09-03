import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:conseil_orientation/services/onboarding_service.dart';
import 'package:conseil_orientation/theme_provider.dart';
import 'package:provider/provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _confettiController;
  String _userName = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );
    _confettiController = AnimationController(
      duration: Duration(milliseconds: 3000),
      vsync: this,
    );

    _loadUserData();
    _startAnimations();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final userProfile = await OnboardingService.getUserProfile();
    setState(() {
      _userName = userProfile['name'] ?? 'Étudiant';
      _isLoading = false;
    });
  }

  void _startAnimations() async {
    await Future.delayed(Duration(milliseconds: 500));
    _animationController.forward();
    await Future.delayed(Duration(milliseconds: 1000));
    _confettiController.forward();
  }

  void _goToHome() {
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Color(0xFF121212) : Color(0xFFFAFAFA),
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  themeProvider.primaryColor.withOpacity(0.1),
                  isDark ? Color(0xFF121212) : Color(0xFFFAFAFA),
                ],
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Success icon
                          Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: themeProvider.primaryColor.withOpacity(
                                    0.1,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check_circle,
                                  size: 80,
                                  color: themeProvider.primaryColor,
                                ),
                              )
                              .animate(controller: _animationController)
                              .scale(
                                duration: Duration(milliseconds: 800),
                                curve: Curves.elasticOut,
                              )
                              .then()
                              .shake(
                                duration: Duration(milliseconds: 500),
                                hz: 4,
                              ),

                          SizedBox(height: 40),

                          // Welcome message
                          Text(
                                'Bienvenue !',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                                textAlign: TextAlign.center,
                              )
                              .animate(controller: _animationController)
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

                          // Personalized message
                          if (!_isLoading)
                            Text(
                                  'Bonjour $_userName !',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: themeProvider.primaryColor,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                                .animate(controller: _animationController)
                                .fadeIn(
                                  duration: Duration(milliseconds: 600),
                                  delay: Duration(milliseconds: 600),
                                )
                                .slideY(
                                  begin: 0.3,
                                  duration: Duration(milliseconds: 600),
                                  delay: Duration(milliseconds: 600),
                                ),

                          SizedBox(height: 24),

                          // Completion message
                          Text(
                                'Votre profil est maintenant configuré et vous êtes prêt à commencer votre parcours d\'orientation !',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isDark
                                      ? Colors.white70
                                      : Colors.black54,
                                  height: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              )
                              .animate(controller: _animationController)
                              .fadeIn(
                                duration: Duration(milliseconds: 600),
                                delay: Duration(milliseconds: 900),
                              )
                              .slideY(
                                begin: 0.3,
                                duration: Duration(milliseconds: 600),
                                delay: Duration(milliseconds: 900),
                              ),

                          SizedBox(height: 40),

                          // Features summary
                          Container(
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white10 : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.white24
                                        : Colors.black12,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    _buildFeatureItem(
                                      icon: Icons.smart_toy,
                                      title: 'Assistant IA',
                                      description: 'Conseils personnalisés',
                                      color: Color(0xFF4CAF50),
                                      delay: 1200,
                                    ),
                                    SizedBox(height: 16),
                                    _buildFeatureItem(
                                      icon: Icons.school,
                                      title: 'Bourses d\'Études',
                                      description: 'Plus de 1000 opportunités',
                                      color: Color(0xFFFF9800),
                                      delay: 1400,
                                    ),
                                    SizedBox(height: 16),
                                    _buildFeatureItem(
                                      icon: Icons.explore,
                                      title: 'Domaines d\'Études',
                                      description: 'Exploration complète',
                                      color: Color(0xFF2196F3),
                                      delay: 1600,
                                    ),
                                  ],
                                ),
                              )
                              .animate(controller: _animationController)
                              .fadeIn(
                                duration: Duration(milliseconds: 600),
                                delay: Duration(milliseconds: 1200),
                              )
                              .slideY(
                                begin: 0.3,
                                duration: Duration(milliseconds: 600),
                                delay: Duration(milliseconds: 1200),
                              ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Start button
                Container(
                  padding: EdgeInsets.all(24),
                  child:
                      ElevatedButton(
                            onPressed: _goToHome,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: themeProvider.primaryColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 48,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 8,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Commencer l\'aventure',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Icon(Icons.rocket_launch, size: 24),
                              ],
                            ),
                          )
                          .animate(controller: _animationController)
                          .fadeIn(
                            duration: Duration(milliseconds: 600),
                            delay: Duration(milliseconds: 1800),
                          )
                          .slideY(
                            begin: 0.3,
                            duration: Duration(milliseconds: 600),
                            delay: Duration(milliseconds: 1800),
                          ),
                ),
              ],
            ),
          ),

          // Confetti effect
          ...List.generate(20, (index) {
            return Positioned(
              left: (index * 20.0) % MediaQuery.of(context).size.width,
              top: -50,
              child: AnimatedBuilder(
                animation: _confettiController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(
                      0,
                      _confettiController.value *
                          (MediaQuery.of(context).size.height + 100),
                    ),
                    child: Transform.rotate(
                      angle: _confettiController.value * 4 * 3.14159,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: [
                            Color(0xFFFF6B6B),
                            Color(0xFF4ECDC4),
                            Color(0xFF45B7D1),
                            Color(0xFF96CEB4),
                            Color(0xFFFFEAA7),
                            Color(0xFFDDA0DD),
                            Color(0xFF98D8C8),
                          ][index % 7],
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required int delay,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
        .animate(controller: _animationController)
        .fadeIn(
          duration: Duration(milliseconds: 400),
          delay: Duration(milliseconds: delay),
        )
        .slideX(
          begin: 0.3,
          duration: Duration(milliseconds: 400),
          delay: Duration(milliseconds: delay),
        );
  }
}
