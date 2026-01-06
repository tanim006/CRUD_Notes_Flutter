import 'package:flutter/material.dart';
import 'package:game_review/Two.dart';

class One extends StatelessWidget {
  const One({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 142),

              // 🔹 Rocket Image
              Center(
                child: Image.asset(
                  "assets/logo.png", // <-- put your image here
                  height: 260,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 109),


              const SizedBox(height: 30),

              // 🔹 Description text
              const Text(
                "A simple way to get to know the games from your loveable store\n"
                    "let’s explore more about the desire\n"
                    "game u want to know more.",
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 40,),

              // 🔹 Get Started Button
            SizedBox(
              width: 320,
              height: 53,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Two()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "GET STARTED",
                  style: TextStyle(
                    color: Colors.white,
                    letterSpacing: 1,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),



            const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
