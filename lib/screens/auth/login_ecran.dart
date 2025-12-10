import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui_auth;

import '../../dao/produit_dao.dart';
import '../admin/admin_home.dart';

class LoginEcran extends StatelessWidget {
  final ProduitDao produitDao;

  const LoginEcran({
    super.key,
    required this.produitDao,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // attente de Firebase
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // non connecté → écran de connexion
        if (!snapshot.hasData) {
          return ui_auth.SignInScreen(
            providers: [
              ui_auth.EmailAuthProvider(),
            ],
          );
        }

        // connecté
        final user = snapshot.data!;
        final isAdmin =
            user.email != null && user.email!.endsWith('@admin.com');

        return Scaffold(
          appBar: AppBar(
            title: Text('Bienvenue ${user.email ?? ''}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                },
              ),
            ],
          ),
          body: isAdmin
              ? const AdminHomeScreen()
              : const Center(
                  child: Text(
                    'Espace utilisateur (écrans user à brancher ici)',
                  ),
                ),
        );
      },
    );
  }
}
