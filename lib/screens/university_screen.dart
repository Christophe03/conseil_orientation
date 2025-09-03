import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:shimmer_animation/shimmer_animation.dart';

class UniversityScreen extends StatefulWidget {
  const UniversityScreen({Key? key}) : super(key: key);

  @override
  State<UniversityScreen> createState() => _UniversityScreenState();
}

class _UniversityScreenState extends State<UniversityScreen>
    with TickerProviderStateMixin {
  List<dynamic> _series = [];
  Map<String, dynamic>? selectedSerie;
  Map<String, dynamic>? selectedUniversity;
  Map<String, dynamic>? selectedFaculty;
  Map<String, dynamic>? selectedLicence;
  bool _isLoading = true;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );
    _loadData();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final String data = await rootBundle.loadString(
        'lib/data/series_mali.json',
      );
      setState(() {
        _series = json.decode(data);
        _isLoading = false;
      });
      _fadeController.forward();
      _slideController.forward();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position:
                Tween<Offset>(
                  begin: const Offset(0.1, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOutCubic,
                  ),
                ),
            child: child,
          ),
        );
      },
      child: _buildCurrentView(colorScheme),
    );
  }

  Widget _buildCurrentView(ColorScheme colorScheme) {
    if (_isLoading) {
      return _buildLoadingView(colorScheme);
    }

    if (selectedLicence != null) {
      return _buildLicenceDetailView(colorScheme);
    }
    if (selectedFaculty != null) {
      return _buildFacultyView(colorScheme);
    }
    if (selectedUniversity != null) {
      return _buildUniversityView(colorScheme);
    }
    if (selectedSerie != null) {
      return _buildSerieView(colorScheme);
    }
    return _buildSeriesListView(colorScheme);
  }

  Widget _buildLoadingView(ColorScheme colorScheme) {
    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              _buildModernHeader(colorScheme, 'Universités', Icons.school),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.builder(
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return Shimmer(
                      duration: const Duration(seconds: 2),
                      color: colorScheme.surface,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        height: 80,
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernHeader(
    ColorScheme colorScheme,
    String title,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colorScheme.primary, colorScheme.primary.withOpacity(0.8)],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Découvrez les formations disponibles',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeriesListView(ColorScheme colorScheme) {
    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(colorScheme, 'Séries', Icons.category),
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(24),
                    itemCount: _series.length,
                    itemBuilder: (context, index) {
                      final serie = _series[index];
                      return _buildModernCard(
                        colorScheme,
                        serie['nom'] ?? '',
                        Icons.category,
                        colorScheme.primary,
                        () => setState(() => selectedSerie = serie),
                        subtitle:
                            '${serie['universite']?.length ?? 0} universités',
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSerieView(ColorScheme colorScheme) {
    final universities = selectedSerie!['universite'] as List<dynamic>? ?? [];
    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: _buildModernAppBar(
        colorScheme,
        selectedSerie!['nom'] ?? 'Série',
        Icons.category,
        () => setState(() => selectedSerie = null),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(
              colorScheme,
              selectedSerie!['nom'] ?? 'Série',
              Icons.category,
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: universities.length,
                itemBuilder: (context, index) {
                  final university = universities[index];
                  return _buildModernCard(
                    colorScheme,
                    university['nom'] ?? '',
                    Icons.school,
                    colorScheme.secondary,
                    () => setState(() => selectedUniversity = university),
                    subtitle: '${university['fac']?.length ?? 0} facultés',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUniversityView(ColorScheme colorScheme) {
    final university = selectedUniversity!;
    final faculties = university['fac'] as List<dynamic>? ?? [];
    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: _buildModernAppBar(
        colorScheme,
        university['nom'] ?? 'Université',
        Icons.school,
        () => setState(() => selectedUniversity = null),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(
              colorScheme,
              university['nom'] ?? 'Université',
              Icons.school,
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: faculties.length,
                itemBuilder: (context, index) {
                  final faculty = faculties[index];
                  return _buildModernCard(
                    colorScheme,
                    faculty['nom'] ?? '',
                    Icons.account_balance,
                    colorScheme.tertiary,
                    () => setState(() => selectedFaculty = faculty),
                    subtitle: '${faculty['licence']?.length ?? 0} licences',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFacultyView(ColorScheme colorScheme) {
    final faculty = selectedFaculty!;
    final licences = faculty['licence'] as List<dynamic>? ?? [];
    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: _buildModernAppBar(
        colorScheme,
        faculty['nom'] ?? 'Faculté',
        Icons.account_balance,
        () => setState(() => selectedFaculty = null),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(
              colorScheme,
              faculty['nom'] ?? 'Faculté',
              Icons.account_balance,
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: licences.length,
                itemBuilder: (context, index) {
                  final licence = licences[index];
                  return _buildModernCard(
                    colorScheme,
                    licence['nom'] ?? '',
                    Icons.school,
                    colorScheme.primary,
                    () => setState(() => selectedLicence = licence),
                    subtitle: 'Formation universitaire',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenceDetailView(ColorScheme colorScheme) {
    final licence = selectedLicence!;
    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: _buildModernAppBar(
        colorScheme,
        licence['nom'] ?? 'Licence',
        Icons.school,
        () => setState(() => selectedLicence = null),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLicenceHeader(colorScheme, licence),
              const SizedBox(height: 32),
              _buildDebouchesSection(colorScheme, licence),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildModernAppBar(
    ColorScheme colorScheme,
    String title,
    IconData icon,
    VoidCallback onBack,
  ) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(icon, color: colorScheme.primary),
          onPressed: onBack,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        softWrap: true,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildModernCard(
    ColorScheme colorScheme,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap, {
    String? subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colorScheme.surface,
                  colorScheme.surface.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: colorScheme.onSurface,
                        ),
                        softWrap: true,
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: colorScheme.onSurface.withOpacity(0.7),
                            fontSize: 14,
                          ),
                          softWrap: true,
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.arrow_forward_ios, color: color, size: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLicenceHeader(
    ColorScheme colorScheme,
    Map<String, dynamic> licence,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colorScheme.primary, colorScheme.primary.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.school, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  licence['nom'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Formation universitaire',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDebouchesSection(
    ColorScheme colorScheme,
    Map<String, dynamic> licence,
  ) {
    final debouches = licence['debouche'] as List<dynamic>? ?? [];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.secondary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.work, color: colorScheme.secondary, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                'Débouchés professionnels',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (debouches.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: debouches.asMap().entries.map<Widget>((entry) {
                final index = entry.key;
                final debouche = entry.value;

                return Container(
                  margin: EdgeInsets.only(
                    bottom: index < debouches.length - 1 ? 16 : 0,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 2),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: colorScheme.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          debouche.toString(),
                          style: TextStyle(
                            color: colorScheme.onSurface,
                            fontSize: 15,
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            )
          else
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.surface.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colorScheme.onSurface.withOpacity(0.1),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: colorScheme.onSurface.withOpacity(0.6),
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Aucun débouché renseigné pour le moment.',
                      style: TextStyle(
                        color: colorScheme.onSurface.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
