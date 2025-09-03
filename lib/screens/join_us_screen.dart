import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:conseil_orientation/theme_provider.dart';
import 'package:provider/provider.dart';

class JoinUsScreen extends StatefulWidget {
  const JoinUsScreen({Key? key}) : super(key: key);

  @override
  State<JoinUsScreen> createState() => _JoinUsScreenState();
}

class _JoinUsScreenState extends State<JoinUsScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.4), end: Offset.zero)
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

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.primaryColor;
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Nous Rejoindre',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              primaryColor.withOpacity(0.1),
              primaryColor.withOpacity(0.05),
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
                      // Icône principale
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              primaryColor.withOpacity(0.1),
                              primaryColor.withOpacity(0.05),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withOpacity(0.2),
                              blurRadius: 25,
                              offset: Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.people,
                          size: 60,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(height: 24),
                      Text(
                        'Rejoignez notre communauté',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Suivez-nous sur nos réseaux sociaux pour rester informé des dernières actualités, conseils et mises à jour de l\'application.',
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark ? Colors.white70 : Colors.black54,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Contenu principal avec animation
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        _buildSocialCard(
                          'TikTok',
                          'Découvrez nos vidéos courtes et conseils d\'orientation',
                          Icons.music_note,
                          'https://www.tiktok.com/@tcd_dev17?_t=ZM-8zLj4j54twE&_r=1',
                          Color(0xFF000000),
                          primaryColor,
                          isDark,
                        ),
                        SizedBox(height: 20),
                        _buildSocialCard(
                          'Facebook',
                          'Rejoignez notre page pour les actualités et discussions',
                          Icons.facebook,
                          'https://www.facebook.com/profile.php?id=61551246412748',
                          Color(0xFF1877F2),
                          primaryColor,
                          isDark,
                        ),
                        SizedBox(height: 20),
                        _buildSocialCard(
                          'WhatsApp',
                          'Recevez nos notifications et conseils en direct',
                          Icons.message,
                          'https://whatsapp.com/channel/0029VbBOKs6G8l56i5WhRF3x',
                          Color(0xFF25D366),
                          primaryColor,
                          isDark,
                        ),
                        SizedBox(height: 32),
                        _buildInfoSection(primaryColor, isDark),
                        SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialCard(
    String title,
    String description,
    IconData icon,
    String url,
    Color brandColor,
    Color primaryColor,
    bool isDark,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _launchURL(url),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                // Icône de la plateforme
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: brandColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: brandColor, size: 30),
                ),
                SizedBox(width: 16),
                // Contenu
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white70 : Colors.black54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                // Flèche
                Icon(Icons.arrow_forward_ios, color: primaryColor, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection(Color primaryColor, bool isDark) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white10 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.info_outline, color: primaryColor, size: 20),
              ),
              SizedBox(width: 12),
              Text(
                'Pourquoi nous rejoindre ?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildInfoItem(
            '📱 Actualités en temps réel',
            'Soyez les premiers informés des nouvelles fonctionnalités',
            primaryColor,
            isDark,
          ),
          SizedBox(height: 12),
          _buildInfoItem(
            '💡 Conseils d\'orientation',
            'Recevez des conseils personnalisés et des astuces',
            primaryColor,
            isDark,
          ),
          SizedBox(height: 12),
          _buildInfoItem(
            '🎓 Ressources éducatives',
            'Accédez à du contenu exclusif sur l\'orientation',
            primaryColor,
            isDark,
          ),
          SizedBox(height: 12),
          _buildInfoItem(
            '🤝 Communauté active',
            'Échangez avec d\'autres étudiants et conseillers',
            primaryColor,
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    String title,
    String description,
    Color primaryColor,
    bool isDark,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: EdgeInsets.only(top: 6, right: 12),
          decoration: BoxDecoration(
            color: primaryColor,
            shape: BoxShape.circle,
          ),
        ),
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
              SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : Colors.black54,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _launchURL(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      
      // Vérifier si l'URL peut être lancée
      if (await canLaunchUrl(uri)) {
        // Essayer de lancer l'URL avec différents modes
        bool launched = false;
        
        // Essayer d'abord en mode application externe
        try {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          launched = true;
        } catch (e) {
          // Si ça échoue, essayer en mode inAppWebView
          try {
            await launchUrl(uri, mode: LaunchMode.inAppWebView);
            launched = true;
          } catch (e2) {
            // Si ça échoue aussi, essayer en mode platformDefault
            try {
              await launchUrl(uri, mode: LaunchMode.platformDefault);
              launched = true;
            } catch (e3) {
              launched = false;
            }
          }
        }
        
        if (!launched) {
          throw Exception('Impossible de lancer l\'URL');
        }
      } else {
        // Si l'URL ne peut pas être lancée, essayer de l'ouvrir dans le navigateur
        final browserUri = Uri.parse('https://$url');
        if (await canLaunchUrl(browserUri)) {
          await launchUrl(browserUri, mode: LaunchMode.externalApplication);
        } else {
          throw Exception('Impossible d\'ouvrir le lien');
        }
      }
    } catch (e) {
      // Afficher un message d'erreur plus informatif
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: Impossible d\'ouvrir le lien. Vérifiez votre connexion internet.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
    }
  }
}
