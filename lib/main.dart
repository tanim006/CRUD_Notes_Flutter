import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'splash_screen.dart';
import 'package:game_review/auth/auth-gate.dart';

void main() async  {
  // Supabase setup
  await Supabase.initialize(url:"https://nbwslrvkllalvcmcupyq.supabase.co" , anonKey:"sb_publishable_yMl8QteEfzXGEuOvel8_OA_jzbqzXMn" );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // Splash screen first
    );
  }
}
