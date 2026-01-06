import 'package:flutter/material.dart';
import 'package:game_review/Home.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:game_review/Log.dart';
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: Supabase.instance.client.auth.onAuthStateChange,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator(),),
        );
      }
      final session = snapshot.hasData ? snapshot.data!.session : null;
      if (session != null) {
        return  home();
      }
      else {
        return const Log();
      }
    },
    );
  }
}
