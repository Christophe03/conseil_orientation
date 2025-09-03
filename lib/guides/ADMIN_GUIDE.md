# Guide d'Administration - Conseil d'Orientation

## 👨‍💼 Guide pour les Administrateurs

### Table des Matières
1. [Accès à l'Administration](#accès-à-ladministration)
2. [Gestion des Utilisateurs](#gestion-des-utilisateurs)
3. [Modération des Contenus](#modération-des-contenus)
4. [Gestion des Bourses](#gestion-des-bourses)
5. [Gestion des Publications](#gestion-des-publications)
6. [Statistiques et Rapports](#statistiques-et-rapports)
7. [Configuration Système](#configuration-système)
8. [Sécurité et Permissions](#sécurité-et-permissions)
9. [Maintenance](#maintenance)
10. [Support Utilisateur](#support-utilisateur)

---

## 🔐 Accès à l'Administration

### Connexion Administrateur
1. **Accéder à l'application** avec un compte administrateur
2. **Naviguer vers le profil** utilisateur
3. **Sélectionner "Administration"** dans le menu
4. **Saisir les identifiants** administrateur

### Rôles Administrateurs
- **Super Admin** : Accès complet à toutes les fonctionnalités
- **Admin** : Gestion des contenus et utilisateurs
- **Modérateur** : Modération des publications et commentaires
- **Support** : Accès limité au support utilisateur

### Interface d'Administration
```
Dashboard Admin
├── Utilisateurs
├── Contenus
├── Bourses
├── Stages
├── Statistiques
├── Configuration
└── Support
```

---

## 👥 Gestion des Utilisateurs

### Vue d'Ensemble des Utilisateurs
- **Liste complète** des utilisateurs inscrits
- **Filtres** par statut, date d'inscription, activité
- **Recherche** par nom, email, ou ID
- **Statistiques** d'utilisation

### Actions sur les Utilisateurs

#### Modifier un Utilisateur
```dart
// Interface d'édition
class UserEditScreen extends StatefulWidget {
  final String userId;
  
  // Champs modifiables
  - Nom et prénom
  - Email
  - Statut (actif/inactif)
  - Rôle utilisateur
  - Date de naissance
  - Niveau d'études
}
```

#### Suspendre un Utilisateur
- **Raison de suspension** (obligatoire)
- **Durée de suspension** (temporaire/permanente)
- **Notification automatique** à l'utilisateur
- **Historique** des suspensions

#### Supprimer un Utilisateur
- **Confirmation** obligatoire
- **Sauvegarde** des données importantes
- **Suppression** des contenus associés
- **Notification** à l'équipe

### Gestion des Rôles
```dart
enum UserRole {
  user,        // Utilisateur standard
  moderator,   // Modérateur
  admin,       // Administrateur
  superAdmin   // Super administrateur
}

// Permissions par rôle
class RolePermissions {
  static const Map<UserRole, List<String>> permissions = {
    UserRole.user: ['read_content', 'create_post'],
    UserRole.moderator: ['moderate_content', 'manage_users'],
    UserRole.admin: ['manage_system', 'view_statistics'],
    UserRole.superAdmin: ['all_permissions'],
  };
}
```

---

## 📝 Modération des Contenus

### Publications
- **Signalements** automatiques et manuels
- **Filtres** par type de contenu
- **Actions** : approuver, rejeter, modifier
- **Historique** des modérations

### Commentaires
- **Modération** en temps réel
- **Filtres** anti-spam
- **Actions** : supprimer, masquer, bannir utilisateur
- **Rapports** de modération

### Système de Signalement
```dart
enum ReportType {
  inappropriate,    // Contenu inapproprié
  spam,            // Spam
  harassment,      // Harcèlement
  misinformation,  // Désinformation
  copyright,       // Violation de droits d'auteur
  other            // Autre
}

class Report {
  final String id;
  final String reporterId;
  final String contentId;
  final ReportType type;
  final String description;
  final DateTime createdAt;
  final ReportStatus status;
}
```

### Actions de Modération
1. **Approuver** - Le contenu devient visible
2. **Rejeter** - Le contenu est supprimé
3. **Modifier** - Correction du contenu
4. **Masquer** - Contenu invisible mais conservé
5. **Bannir** - Utilisateur temporairement suspendu

---

## 🎓 Gestion des Bourses

### Ajout d'une Nouvelle Bourse
```dart
class BourseForm {
  // Informations de base
  String titre;
  String description;
  double montant;
  String devise;
  
  // Critères d'éligibilité
  List<String> paysEligibles;
  List<String> domainesEtudes;
  double moyenneMinimale;
  int ageMax;
  
  // Dates importantes
  DateTime dateOuverture;
  DateTime dateFermeture;
  DateTime dateResultat;
  
  // Documents requis
  List<String> documentsRequis;
  
  // Contact
  String contactEmail;
  String contactTelephone;
}
```

### Gestion des Candidatures
- **Suivi** des candidatures reçues
- **Filtres** par statut, date, critères
- **Export** des données
- **Notifications** automatiques

### Validation des Candidatures
1. **Vérification** automatique des critères
2. **Validation** manuelle des documents
3. **Sélection** des candidats
4. **Notification** des résultats

### Statistiques des Bourses
- **Nombre** de candidatures par bourse
- **Taux** d'acceptation
- **Répartition** géographique
- **Performance** des bourses

---

## 📰 Gestion des Publications

### Types de Publications
- **Articles** d'orientation
- **Actualités** éducatives
- **Témoignages** d'étudiants
- **Guides** pratiques
- **Interviews** de professionnels

### Création de Contenu
```dart
class PublicationForm {
  String titre;
  String contenu;
  String resume;
  List<String> tags;
  String categorie;
  String auteur;
  DateTime datePublication;
  bool publie;
  String imagePrincipale;
  List<String> imagesSupplementaires;
}
```

### Workflow de Publication
1. **Rédaction** du contenu
2. **Révision** par l'équipe
3. **Validation** par un modérateur
4. **Publication** automatique ou manuelle
5. **Promotion** sur les réseaux sociaux

### Gestion des Médias
- **Upload** d'images et vidéos
- **Optimisation** automatique
- **Stockage** sécurisé
- **CDN** pour la performance

---

## 📊 Statistiques et Rapports

### Tableau de Bord Principal
```dart
class AdminDashboard {
  // Métriques utilisateurs
  int totalUtilisateurs;
  int nouveauxUtilisateurs;
  int utilisateursActifs;
  double tauxRetention;
  
  // Métriques contenus
  int totalPublications;
  int publicationsModerees;
  int signalementsEnCours;
  
  // Métriques bourses
  int totalBourses;
  int candidaturesRecues;
  double tauxAcceptation;
  
  // Performance système
  double tempsReponse;
  int erreursServeur;
  double utilisationStockage;
}
```

### Rapports Détaillés

#### Rapport Utilisateurs
- **Inscriptions** par période
- **Activité** des utilisateurs
- **Répartition** géographique
- **Engagement** par fonctionnalité

#### Rapport Contenus
- **Publications** les plus populaires
- **Temps** de lecture moyen
- **Partages** et interactions
- **Performance** des tags

#### Rapport Bourses
- **Demandes** par bourse
- **Répartition** par pays
- **Taux** de réussite
- **Impact** des campagnes

### Export des Données
- **Format** CSV, Excel, PDF
- **Filtres** personnalisables
- **Planification** automatique
- **Sécurité** des exports

---

## ⚙️ Configuration Système

### Paramètres Généraux
```dart
class SystemConfig {
  // Configuration de l'application
  String appName;
  String appVersion;
  String supportEmail;
  String privacyPolicyUrl;
  
  // Configuration des notifications
  bool emailNotifications;
  bool pushNotifications;
  bool smsNotifications;
  
  // Configuration de sécurité
  int sessionTimeout;
  bool twoFactorAuth;
  int maxLoginAttempts;
  
  // Configuration des contenus
  int maxFileSize;
  List<String> allowedFileTypes;
  bool autoModeration;
}
```

### Configuration des Thèmes
- **Couleurs** principales
- **Typographie** par défaut
- **Images** de marque
- **Thèmes** saisonniers

### Configuration des Notifications
- **Templates** d'emails
- **Messages** push
- **Fréquence** des rappels
- **Préférences** par utilisateur

---

## 🔒 Sécurité et Permissions

### Gestion des Sessions
- **Durée** de session configurable
- **Déconnexion** automatique
- **Historique** des connexions
- **Détection** d'anomalies

### Audit Trail
```dart
class AuditLog {
  final String id;
  final String userId;
  final String action;
  final String resource;
  final Map<String, dynamic> details;
  final DateTime timestamp;
  final String ipAddress;
  final String userAgent;
}
```

### Actions Auditées
- **Connexions** et déconnexions
- **Modifications** de données
- **Suppressions** de contenus
- **Changements** de permissions
- **Accès** aux données sensibles

### Gestion des Permissions
```dart
class Permission {
  final String id;
  final String name;
  final String description;
  final List<String> roles;
}

// Permissions principales
final List<Permission> systemPermissions = [
  Permission('users.read', 'Lire les utilisateurs', ['admin', 'moderator']),
  Permission('users.write', 'Modifier les utilisateurs', ['admin']),
  Permission('users.delete', 'Supprimer les utilisateurs', ['admin']),
  Permission('content.moderate', 'Modérer les contenus', ['admin', 'moderator']),
  Permission('system.config', 'Configurer le système', ['admin']),
];
```

---

## 🔧 Maintenance

### Tâches de Maintenance Régulières

#### Nettoyage des Données
- **Suppression** des comptes inactifs
- **Archivage** des anciennes publications
- **Nettoyage** des fichiers temporaires
- **Optimisation** de la base de données

#### Sauvegarde
- **Sauvegarde** quotidienne automatique
- **Test** de restauration mensuel
- **Stockage** sécurisé hors site
- **Rétention** des sauvegardes

#### Monitoring
- **Surveillance** des performances
- **Alertes** en cas d'anomalie
- **Rapports** de disponibilité
- **Métriques** de santé système

### Procédures d'Urgence

#### Incident de Sécurité
1. **Isoler** le système compromis
2. **Analyser** l'impact
3. **Corriger** la vulnérabilité
4. **Notifier** les utilisateurs
5. **Documenter** l'incident

#### Panne Système
1. **Diagnostiquer** la cause
2. **Restaurer** depuis la sauvegarde
3. **Vérifier** l'intégrité des données
4. **Remettre** en service
5. **Analyser** les causes racines

---

## 🆘 Support Utilisateur

### Centre d'Aide
- **FAQ** interactive
- **Guides** d'utilisation
- **Tutoriels** vidéo
- **Base de connaissances**

### Système de Tickets
```dart
class SupportTicket {
  final String id;
  final String userId;
  final String subject;
  final String description;
  final TicketPriority priority;
  final TicketStatus status;
  final String assignedTo;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final List<TicketMessage> messages;
}

enum TicketPriority {
  low,      // Faible
  medium,   // Moyenne
  high,     // Élevée
  urgent    // Urgente
}

enum TicketStatus {
  open,      // Ouvert
  inProgress, // En cours
  waiting,   // En attente
  resolved,  // Résolu
  closed     // Fermé
}
```

### Gestion des Tickets
1. **Réception** du ticket
2. **Classification** par priorité
3. **Attribution** à un agent
4. **Suivi** de la résolution
5. **Fermeture** et évaluation

### Métriques de Support
- **Temps** de réponse moyen
- **Taux** de résolution
- **Satisfaction** client
- **Performance** des agents

---

## 📚 Ressources Additionnelles

### Documentation Technique
- [Guide de Développement](./DEVELOPMENT_GUIDE.md)
- [Guide Utilisateur](./USER_GUIDE.md)
- [API Documentation](./API_GUIDE.md)

### Outils d'Administration
- **Supabase Dashboard** - Gestion de la base de données
- **Firebase Console** - Analytics et crashlytics
- **Google Analytics** - Suivi des performances
- **Sentry** - Monitoring des erreurs

### Contacts d'Urgence
- **Support technique** : [email]
- **Sécurité** : [email]
- **Développement** : [email]

---

## 📋 Checklist Administrateur

### Tâches Quotidiennes
- [ ] Vérifier les nouveaux signalements
- [ ] Valider les candidatures bourses
- [ ] Répondre aux tickets support
- [ ] Vérifier les métriques système

### Tâches Hebdomadaires
- [ ] Analyser les rapports d'activité
- [ ] Modérer les contenus en attente
- [ ] Nettoyer les données temporaires
- [ ] Mettre à jour la documentation

### Tâches Mensuelles
- [ ] Réviser les permissions utilisateurs
- [ ] Analyser les performances système
- [ ] Mettre à jour les configurations
- [ ] Former les nouveaux administrateurs

---

*Dernière mise à jour : [DATE]*
*Version : 1.0* 