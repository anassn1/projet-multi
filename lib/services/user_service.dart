import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/produit.dart';
import 'produit_service.dart';

enum UserRole { admin, user }

class AppUser {
  final String uid;
  final String? email;
  final String? displayName;
  final UserRole role;

  AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
  });
}

class UserService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ProduitService produitService;

  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;

  int get favorisCount =>
      produitService.favoris.length; // nb de produits favoris

  UserService({required this.produitService}) {
    // écouter les changements d’auth
    _auth.authStateChanges().listen(_onAuthChanged);
  }

  void _onAuthChanged(User? firebaseUser) {
    if (firebaseUser == null) {
      _currentUser = null;
    } else {
      final email = firebaseUser.email;
      final isAdmin = email != null && email.endsWith('@admin.com');
      _currentUser = AppUser(
        uid: firebaseUser.uid,
        email: email,
        displayName: firebaseUser.displayName,
        role: isAdmin ? UserRole.admin : UserRole.user,
      );
    }
    notifyListeners();
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Retourne true si l’utilisateur courant est admin.
  bool get isAdmin => _currentUser?.role == UserRole.admin;

  /// Infos textuelles pour écran de profil.
  String get displayName {
    if (_currentUser?.displayName != null &&
        _currentUser!.displayName!.isNotEmpty) {
      return _currentUser!.displayName!;
    }
    return _currentUser?.email ?? 'Utilisateur';
  }

  String? get email => _currentUser?.email;

  /// Exemple de méthode pour exposer la liste des favoris au profil / écrans user.
  List<Produit> get favoris => produitService.favoris;
}
