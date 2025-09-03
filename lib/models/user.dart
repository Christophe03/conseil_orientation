class User {
  final String id;
  final String profil;
  final String motDePasseHache;
  final String droits;
  final DateTime? derniereConnexion;

  User({
    required this.id,
    required this.profil,
    required this.motDePasseHache,
    required this.droits,
    this.derniereConnexion,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      profil: map['profil'] ?? '',
      motDePasseHache: map['mot_de_passe_hache'] ?? '',
      droits: map['droits'] ?? '',
      derniereConnexion: map['derniere_connexion'] != null
          ? DateTime.parse(map['derniere_connexion'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'profil': profil,
      'mot_de_passe_hache': motDePasseHache,
      'droits': droits,
      'derniere_connexion': derniereConnexion?.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? profil,
    String? motDePasseHache,
    String? droits,
    DateTime? derniereConnexion,
  }) {
    return User(
      id: id ?? this.id,
      profil: profil ?? this.profil,
      motDePasseHache: motDePasseHache ?? this.motDePasseHache,
      droits: droits ?? this.droits,
      derniereConnexion: derniereConnexion ?? this.derniereConnexion,
    );
  }

  /// Vérifier si l'utilisateur est un super admin
  bool get isSuperAdmin => profil == 'superAdmin';

  /// Vérifier si l'utilisateur a des droits complets
  bool get hasFullAccess => droits == 'full_access' || isSuperAdmin;

  /// Vérifier si l'utilisateur a des droits limités
  bool get hasLimitedAccess => droits == 'limited_access';

  @override
  String toString() {
    return 'User(id: $id, profil: $profil, droits: $droits, derniereConnexion: $derniereConnexion)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.profil == profil &&
        other.motDePasseHache == motDePasseHache &&
        other.droits == droits &&
        other.derniereConnexion == derniereConnexion;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        profil.hashCode ^
        motDePasseHache.hashCode ^
        droits.hashCode ^
        derniereConnexion.hashCode;
  }
}
