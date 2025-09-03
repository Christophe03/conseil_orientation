import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();

  /// Vérifie si l'appareil a une connexion Internet active
  Future<bool> hasInternetConnection() async {
    try {
      // Vérifier d'abord la connectivité réseau
      final connectivityResult = await _connectivity.checkConnectivity();

      if (connectivityResult == ConnectivityResult.none) {
        return false;
      }

      // Vérifier la connectivité Internet en testant une requête
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    } catch (e) {
      // En cas d'erreur, on considère qu'il n'y a pas de connexion
      return false;
    }
  }

  /// Écoute les changements de connectivité
  Stream<ConnectivityResult> get connectivityStream {
    return _connectivity.onConnectivityChanged;
  }

  /// Vérifie le type de connexion actuel
  Future<ConnectivityResult> getCurrentConnectivity() async {
    return await _connectivity.checkConnectivity();
  }

  /// Retourne un message d'erreur approprié selon le type de problème
  String getErrorMessage(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.none:
        return 'Aucune connexion Internet détectée. Veuillez vérifier votre connexion.';
      case ConnectivityResult.mobile:
        return 'Connexion mobile détectée.';
      case ConnectivityResult.wifi:
        return 'Connexion WiFi détectée.';
      case ConnectivityResult.ethernet:
        return 'Connexion Ethernet détectée.';
      case ConnectivityResult.bluetooth:
        return 'Connexion Bluetooth détectée.';
      case ConnectivityResult.vpn:
        return 'Connexion VPN détectée.';
      case ConnectivityResult.other:
        return 'Autre type de connexion détecté.';
    }
  }
}

