import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:conseil_orientation/theme_provider.dart';
import 'package:provider/provider.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({Key? key}) : super(key: key);

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  String _selectedLevel = 'Lycée';
  String _selectedInterests = '';
  List<String> _selectedInterestsList = [];
  int _currentStep = 0;

  final List<String> _educationLevels = [
    'Collège',
    'Lycée',
    'Bac',
    'Bac+1',
    'Bac+2',
    'Bac+3',
    'Bac+4',
    'Bac+5+',
  ];

  final List<String> _interests = [
    'Sciences',
    'Technologie',
    'Arts',
    'Littérature',
    'Histoire',
    'Géographie',
    'Mathématiques',
    'Physique',
    'Chimie',
    'Biologie',
    'Informatique',
    'Économie',
    'Droit',
    'Médecine',
    'Ingénierie',
    'Architecture',
    'Design',
    'Musique',
    'Sport',
    'Langues',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() {
        _currentStep++;
      });
    } else {
      _saveProfile();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _toggleInterest(String interest) {
    setState(() {
      if (_selectedInterestsList.contains(interest)) {
        _selectedInterestsList.remove(interest);
      } else {
        if (_selectedInterestsList.length < 5) {
          _selectedInterestsList.add(interest);
        }
      }
      _selectedInterests = _selectedInterestsList.join(', ');
    });
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('user_name', _nameController.text);
      await prefs.setString('user_age', _ageController.text);
      await prefs.setString('user_level', _selectedLevel);
      await prefs.setString('user_interests', _selectedInterests);
      await prefs.setBool('profile_completed', true);

      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/home');
      }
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
        leading: _currentStep > 0
            ? IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: isDark ? Colors.white : Colors.black,
                ),
                onPressed: _previousStep,
              )
            : null,
        title: Text(
          'Configuration du Profil',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: List.generate(4, (index) {
                  return Expanded(
                    child:
                        Container(
                          height: 4,
                          margin: EdgeInsets.only(right: index < 3 ? 8 : 0),
                          decoration: BoxDecoration(
                            color: index <= _currentStep
                                ? themeProvider.primaryColor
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

            // Step Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child:
                  Text(
                        _getStepTitle(),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      )
                      .animate()
                      .fadeIn(duration: Duration(milliseconds: 400))
                      .slideY(
                        begin: 0.3,
                        duration: Duration(milliseconds: 400),
                      ),
            ),

            // Step Content
            Expanded(
              child: Form(key: _formKey, child: _buildStepContent()),
            ),

            // Navigation Buttons
            Container(
              padding: EdgeInsets.all(24),
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousStep,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: themeProvider.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Précédent',
                          style: TextStyle(
                            color: themeProvider.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                  if (_currentStep > 0) SizedBox(width: 16),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: _nextStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: themeProvider.primaryColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                      ),
                      child: Text(
                        _currentStep == 3 ? 'Terminer' : 'Suivant',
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

  String _getStepTitle() {
    switch (_currentStep) {
      case 0:
        return 'Comment vous appelez-vous ?';
      case 1:
        return 'Quel est votre âge ?';
      case 2:
        return 'Quel est votre niveau d\'études ?';
      case 3:
        return 'Quels sont vos centres d\'intérêt ?';
      default:
        return '';
    }
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildNameStep();
      case 1:
        return _buildAgeStep();
      case 2:
        return _buildLevelStep();
      case 3:
        return _buildInterestsStep();
      default:
        return Container();
    }
  }

  Widget _buildNameStep() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.person,
            size: 80,
            color: themeProvider.primaryColor,
          ).animate().scale(
            duration: Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 32),

          TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Votre nom',
                  hintText: 'Ex: Marie Dupont',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre nom';
                  }
                  return null;
                },
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              ),
        ],
      ),
    );
  }

  Widget _buildAgeStep() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.cake,
            size: 80,
            color: themeProvider.primaryColor,
          ).animate().scale(
            duration: Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 32),

          TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Votre âge',
                  hintText: 'Ex: 17',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: Icon(Icons.cake_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre âge';
                  }
                  final age = int.tryParse(value);
                  if (age == null || age < 12 || age > 100) {
                    return 'Veuillez entrer un âge valide';
                  }
                  return null;
                },
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              ),
        ],
      ),
    );
  }

  Widget _buildLevelStep() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.school,
            size: 80,
            color: themeProvider.primaryColor,
          ).animate().scale(
            duration: Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 32),

          Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isDark ? Colors.white24 : Colors.black12,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonFormField<String>(
                  value: _selectedLevel,
                  decoration: InputDecoration(
                    labelText: 'Niveau d\'études',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    prefixIcon: Icon(Icons.school_outlined),
                  ),
                  items: _educationLevels.map((String level) {
                    return DropdownMenuItem<String>(
                      value: level,
                      child: Text(level),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedLevel = newValue!;
                    });
                  },
                ),
              )
              .animate()
              .fadeIn(
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              )
              .slideY(
                begin: 0.3,
                duration: Duration(milliseconds: 400),
                delay: Duration(milliseconds: 200),
              ),
        ],
      ),
    );
  }

  Widget _buildInterestsStep() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(
            Icons.favorite,
            size: 80,
            color: themeProvider.primaryColor,
          ).animate().scale(
            duration: Duration(milliseconds: 600),
            curve: Curves.elasticOut,
          ),

          SizedBox(height: 16),

          Text(
            'Sélectionnez jusqu\'à 5 centres d\'intérêt',
            style: TextStyle(
              fontSize: 16,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 24),

          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemCount: _interests.length,
              itemBuilder: (context, index) {
                final interest = _interests[index];
                final isSelected = _selectedInterestsList.contains(interest);

                return InkWell(
                      onTap: () => _toggleInterest(interest),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? themeProvider.primaryColor
                              : (isDark ? Colors.white10 : Colors.white),
                          border: Border.all(
                            color: isSelected
                                ? themeProvider.primaryColor
                                : (isDark ? Colors.white24 : Colors.black12),
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            interest,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : (isDark ? Colors.white : Colors.black87),
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )
                    .animate()
                    .fadeIn(
                      duration: Duration(milliseconds: 400),
                      delay: Duration(milliseconds: index * 50),
                    )
                    .slideY(
                      begin: 0.3,
                      duration: Duration(milliseconds: 400),
                      delay: Duration(milliseconds: index * 50),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}
