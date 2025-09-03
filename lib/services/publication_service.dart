import 'database_service.dart';

class PublicationService {
  // Ajouter une nouvelle publication
  static Future<bool> addPublication({
    required String title,
    required String content,
    required int duration,
    required String status,
    required String category,
    String? amount,
    String? deadline,
    String? company,
    String? location,
    String? salary,
  }) async {
    try {
      final publication = {
        'title': title,
        'content': content,
        'duration': duration,
        'status': status,
        'createdAt': DateTime.now().toIso8601String().split('T')[0],
        'category': category,
        'likes': 0,
        'comments': 0,
        'amount': amount,
        'deadline': deadline,
        'company': company,
        'location': location,
        'salary': salary,
      };

      await DatabaseService.insertPublication(publication);
      return true;
    } catch (e) {
      print('Erreur lors de l\'ajout de la publication: $e');
      return false;
    }
  }

  // Récupérer les publications par catégorie
  static Future<List<Map<String, dynamic>>> getPublicationsByCategory(String category) async {
    try {
      return await DatabaseService.getPublicationsByCategory(category);
    } catch (e) {
      print('Erreur lors de la récupération des publications: $e');
      return [];
    }
  }

  // Récupérer toutes les publications
  static Future<List<Map<String, dynamic>>> getAllPublications() async {
    try {
      return await DatabaseService.getAllPublications();
    } catch (e) {
      print('Erreur lors de la récupération des publications: $e');
      return [];
    }
  }

  // Mettre à jour une publication
  static Future<bool> updatePublication(Map<String, dynamic> publication) async {
    try {
      await DatabaseService.updatePublication(publication);
      return true;
    } catch (e) {
      print('Erreur lors de la mise à jour de la publication: $e');
      return false;
    }
  }

  // Supprimer une publication
  static Future<bool> deletePublication(int id) async {
    try {
      await DatabaseService.deletePublication(id);
      return true;
    } catch (e) {
      print('Erreur lors de la suppression de la publication: $e');
      return false;
    }
  }

  // Obtenir les statistiques par catégorie
  static Future<Map<String, int>> getCategoryStats(String category) async {
    try {
      final totalCount = await DatabaseService.getPublicationCountByCategory(category);
      final publishedCount = await DatabaseService.getPublishedCountByCategory(category);
      
      return {
        'total': totalCount,
        'published': publishedCount,
      };
    } catch (e) {
      print('Erreur lors de la récupération des statistiques: $e');
      return {'total': 0, 'published': 0};
    }
  }

  // Initialiser la base de données avec des données de test
  static Future<void> initializeWithSampleData() async {
    try {
      final existingPublications = await DatabaseService.getAllPublications();
      if (existingPublications.isNotEmpty) return; // Déjà initialisé

      // Données de test pour Actualité
      await addPublication(
        title: 'Nouvelle réforme de l\'éducation',
        content: 'Le gouvernement annonce une nouvelle réforme importante pour améliorer la qualité de l\'éducation...',
        duration: 30,
        status: 'Publié',
        category: 'Actualité',
      );

      await addPublication(
        title: 'Ouverture des inscriptions universitaires',
        content: 'Les inscriptions pour l\'année universitaire 2024-2025 sont maintenant ouvertes...',
        duration: 60,
        status: 'Publié',
        category: 'Actualité',
      );

      await addPublication(
        title: 'Nouveaux programmes de formation',
        content: 'Découvrez les nouveaux programmes de formation disponibles cette année...',
        duration: 45,
        status: 'Brouillon',
        category: 'Actualité',
      );

      // Données de test pour Story
      await addPublication(
        title: 'Le parcours d\'un étudiant en médecine',
        content: 'Découvrez l\'histoire inspirante de Sarah, étudiante en médecine...',
        duration: 7,
        status: 'Publié',
        category: 'Story',
      );

      await addPublication(
        title: 'De l\'informatique à l\'entrepreneuriat',
        content: 'Comment Marc a transformé sa passion pour l\'informatique en entreprise...',
        duration: 14,
        status: 'Publié',
        category: 'Story',
      );

      // Données de test pour Bourse
      await addPublication(
        title: 'Bourse d\'excellence 2024',
        content: 'Bourse de 5000€ pour les étudiants ayant une moyenne supérieure à 16/20...',
        duration: 90,
        status: 'Publié',
        category: 'Bourse',
        amount: '5000€',
        deadline: '2024-03-15',
      );

      await addPublication(
        title: 'Bourse internationale Erasmus+',
        content: 'Programme d\'échange européen pour les étudiants en master...',
        duration: 120,
        status: 'Publié',
        category: 'Bourse',
        amount: '3000€',
        deadline: '2024-02-28',
      );

      // Données de test pour Stage
      await addPublication(
        title: 'Stage développeur web - Google',
        content: 'Stage de 6 mois chez Google pour développer des applications web...',
        duration: 180,
        status: 'Publié',
        category: 'Stage',
        company: 'Google',
        location: 'Paris',
        salary: '1500€/mois',
      );

      await addPublication(
        title: 'Stage marketing digital - Apple',
        content: 'Stage en marketing digital pour promouvoir les nouveaux produits...',
        duration: 90,
        status: 'Publié',
        category: 'Stage',
        company: 'Apple',
        location: 'Lyon',
        salary: '1200€/mois',
      );

      print('Base de données initialisée avec succès');
    } catch (e) {
      print('Erreur lors de l\'initialisation de la base de données: $e');
    }
  }
} 