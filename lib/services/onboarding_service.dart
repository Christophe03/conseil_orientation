import 'package:shared_preferences/shared_preferences.dart';

class OnboardingService {
  static const String _onboardingCompletedKey = 'onboarding_completed';
  static const String _profileCompletedKey = 'profile_completed';
  static const String _quickGuideCompletedKey = 'quick_guide_completed';
  static const String _userNameKey = 'user_name';
  static const String _userAgeKey = 'user_age';
  static const String _userLevelKey = 'user_level';
  static const String _userInterestsKey = 'user_interests';

  // Vérifier si l'onboarding est terminé
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingCompletedKey) ?? false;
  }

  // Vérifier si le profil est configuré
  static Future<bool> isProfileCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_profileCompletedKey) ?? false;
  }

  // Vérifier si le guide rapide est terminé
  static Future<bool> isQuickGuideCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_quickGuideCompletedKey) ?? false;
  }

  // Marquer l'onboarding comme terminé
  static Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingCompletedKey, true);
  }

  // Marquer le profil comme configuré
  static Future<void> completeProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_profileCompletedKey, true);
  }

  // Marquer le guide rapide comme terminé
  static Future<void> completeQuickGuide() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_quickGuideCompletedKey, true);
  }

  // Sauvegarder les informations du profil utilisateur
  static Future<void> saveUserProfile({
    required String name,
    required String age,
    required String level,
    required String interests,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, name);
    await prefs.setString(_userAgeKey, age);
    await prefs.setString(_userLevelKey, level);
    await prefs.setString(_userInterestsKey, interests);
    await prefs.setBool(_profileCompletedKey, true);
  }

  // Récupérer les informations du profil utilisateur
  static Future<Map<String, String>> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString(_userNameKey) ?? '',
      'age': prefs.getString(_userAgeKey) ?? '',
      'level': prefs.getString(_userLevelKey) ?? '',
      'interests': prefs.getString(_userInterestsKey) ?? '',
    };
  }

  // Réinitialiser l'onboarding (pour les tests ou reset)
  static Future<void> resetOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_onboardingCompletedKey);
    await prefs.remove(_profileCompletedKey);
    await prefs.remove(_quickGuideCompletedKey);
    await prefs.remove(_userNameKey);
    await prefs.remove(_userAgeKey);
    await prefs.remove(_userLevelKey);
    await prefs.remove(_userInterestsKey);
  }

  // Obtenir la route de démarrage appropriée
  static Future<String> getInitialRoute() async {
    final onboardingCompleted = await isOnboardingCompleted();
    final quickGuideCompleted = await isQuickGuideCompleted();

    if (!onboardingCompleted) {
      return '/onboarding';
    } else if (!quickGuideCompleted) {
      return '/quick-guide';
    } else {
      return '/home';
    }
  }

  // Vérifier si l'utilisateur est complètement configuré
  static Future<bool> isUserFullyConfigured() async {
    final onboardingCompleted = await isOnboardingCompleted();
    final profileCompleted = await isProfileCompleted();
    final quickGuideCompleted = await isQuickGuideCompleted();

    return onboardingCompleted && profileCompleted && quickGuideCompleted;
  }

  // Obtenir le pourcentage de progression de l'onboarding
  static Future<double> getOnboardingProgress() async {
    final onboardingCompleted = await isOnboardingCompleted();
    final profileCompleted = await isProfileCompleted();
    final quickGuideCompleted = await isQuickGuideCompleted();

    int completedSteps = 0;
    int totalSteps = 3;

    if (onboardingCompleted) completedSteps++;
    if (profileCompleted) completedSteps++;
    if (quickGuideCompleted) completedSteps++;

    return completedSteps / totalSteps;
  }

  // Obtenir les statistiques d'onboarding
  static Future<Map<String, dynamic>> getOnboardingStats() async {
    final onboardingCompleted = await isOnboardingCompleted();
    final profileCompleted = await isProfileCompleted();
    final quickGuideCompleted = await isQuickGuideCompleted();
    final userProfile = await getUserProfile();

    return {
      'onboarding_completed': onboardingCompleted,
      'profile_completed': profileCompleted,
      'quick_guide_completed': quickGuideCompleted,
      'user_has_profile': userProfile['name']?.isNotEmpty ?? false,
      'progress_percentage': await getOnboardingProgress(),
      'user_profile': userProfile,
    };
  }
}
