import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  // Connexion
  Future<String?> signIn(String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        // On va chercher le rôle dans la table profiles
        final profile = await supabase
            .from('profiles')
            .select('role')
            .eq('id', response.user!.id)
            .single();

        return profile['role'] as String; // 'admin_cnps' ou 'agent_controle'
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Inscription (seulement admin peut créer des comptes → tu feras plus tard)
  Future<bool> signUp(String email, String password, String nom, String prenom, String role) async {
    // Tu feras ça depuis l’admin plus tard
    return false;
  }

  // Déconnexion
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  // Récupérer le rôle actuel
  String? getCurrentRole() {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    // On va chercher dans profiles (on peut stocker en mémoire aussi)
    // Pour simplifier, on va le stocker dans User App Metadata plus tard
    return 'agent_controle'; // temporaire
  }
}