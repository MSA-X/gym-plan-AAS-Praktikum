import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static const Color primaryMaroon = Color(0xFF7B1E1E);
  static const Color darkBlack = Color(0xFF0F0F0F);

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    });

    return Scaffold(
      backgroundColor: darkBlack,
      body: Stack(
        children: [
// 🖼️ BACKGROUND IMAGE (FULL SCREEN)
Positioned.fill(
  child: Image.asset(
    'assets/images/splash.jpeg',
    fit: BoxFit.cover,
    alignment: Alignment.center,
  ),
),



          // 🌫️ GRADIENT OVERLAY (BIAR TEKS TETAP KELIHATAN)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  darkBlack,
                  darkBlack.withOpacity(0.85),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // 🎯 CENTER CONTENT
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.fitness_center,
                  size: 90,
                  color: primaryMaroon,
                ),
                SizedBox(height: 16),
                Text(
                  "GYM PLANNER",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Plan • Train • Progress",
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
