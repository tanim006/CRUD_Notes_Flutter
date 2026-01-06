import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

  // 🔹 Log in with email and password
  Future<AuthResponse> signInWithEmailPassword(String email, String password) async {
    return await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // 🔹 Sign up a new user
  Future<AuthResponse> signUpEmailPassword(String email, String password) async {
    return await supabase.auth.signUp(
      email: email,
      password: password,
    );
  }

  // 🔹 Log out
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }
  // user mail
  String ? getCurrentUserEmail(){
    final session = supabase.auth.currentSession;
    final user = session ?.user;
    return user ?.email;
  }
}
