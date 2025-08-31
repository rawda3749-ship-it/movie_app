import 'package:flutter/material.dart';
import 'movie_poster.dart';

class MovieCollageBackground extends StatelessWidget {
  const MovieCollageBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dark background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0A0A0A), Color(0xFF1A1A1A)],
            ),
          ),
        ),

        // Movie posters scattered to match the first screen in image
        Positioned(
          top: 40,
          left: 15,
          child: Transform.rotate(
            angle: -0.15,
            child: const MoviePoster(
              width: 90,
              height: 135,
              title: "THOR",
              colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
            ),
          ),
        ),

        Positioned(
          top: 80,
          right: 30,
          child: Transform.rotate(
            angle: 0.1,
            child: const MoviePoster(
              width: 100,
              height: 150,
              title: "AVENGERS",
              colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
            ),
          ),
        ),

        Positioned(
          top: 180,
          left: 80,
          child: Transform.rotate(
            angle: 0.08,
            child: const MoviePoster(
              width: 85,
              height: 128,
              title: "GUARDIANS",
              colors: [Color(0xFF7B1FA2), Color(0xFFBA68C8)],
            ),
          ),
        ),

        Positioned(
          top: 220,
          right: 15,
          child: Transform.rotate(
            angle: -0.12,
            child: const MoviePoster(
              width: 95,
              height: 142,
              title: "SPIDER-MAN",
              colors: [Color(0xFFD32F2F), Color(0xFFEF5350)],
            ),
          ),
        ),

        Positioned(
          top: 300,
          left: 40,
          child: Transform.rotate(
            angle: 0.05,
            child: const MoviePoster(
              width: 80,
              height: 120,
              title: "IRON MAN",
              colors: [Color(0xFFFF6F00), Color(0xFFFFB300)],
            ),
          ),
        ),

        const Positioned(
          top: 120,
          left: 160,
          child: MoviePoster(
            width: 75,
            height: 112,
            title: "ACTION",
            colors: [Color(0xFF424242), Color(0xFF757575)],
          ),
        ),
      ],
    );
  }
}

class UnderwaterBackground extends StatelessWidget {
  const UnderwaterBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Underwater/Aquaman themed background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF004D5C), Color(0xFF006064), Color(0xFF00838F)],
            ),
          ),
        ),

        // Main movie poster - centered and larger
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            child: const MoviePoster(
              width: 280,
              height: 420,
              title: "AQUAMAN",
              colors: [Color(0xFF00695C), Color(0xFF26A69A)],
            ),
          ),
        ),

        // Underwater effects and silhouettes
        Positioned(
          bottom: 150,
          left: 30,
          child: Container(
            width: 80,
            height: 160,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 120,
          right: 40,
          child: Container(
            width: 100,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
            ),
          ),
        ),

        // Water bubbles effect
        Positioned(
          top: 100,
          left: 50,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          top: 150,
          right: 80,
          child: Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class ExplosionBackground extends StatelessWidget {
  const ExplosionBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Action/explosion themed background
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              colors: [
                Color(0xFFFF6F00),
                Color(0xFFFF8F00),
                Color(0xFFBF360C),
                Color(0xFF8B0000),
              ],
            ),
          ),
        ),

        // Main action movie poster - centered
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            child: const MoviePoster(
              width: 280,
              height: 420,
              title: "ACTION",
              colors: [Color(0xFFD32F2F), Color(0xFFFF5722)],
            ),
          ),
        ),

        // Explosion effects
        Center(
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.orange.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Additional explosion rings
        Center(
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Colors.yellow.withOpacity(0.3), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class NeonPurpleBackground extends StatelessWidget {
  const NeonPurpleBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Purple/sci-fi themed background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF4A148C), Color(0xFF6A1B9A), Color(0xFF8E24AA)],
            ),
          ),
        ),

        // Main sci-fi movie poster - centered
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            child: const MoviePoster(
              width: 280,
              height: 420,
              title: "CYBERPUNK",
              colors: [Color(0xFF7B1FA2), Color(0xFFAB47BC)],
            ),
          ),
        ),

        // Neon effects and glows
        Positioned(
          top: 120,
          right: 60,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.cyanAccent.withOpacity(0.7),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent.withOpacity(0.4),
                  blurRadius: 25,
                  spreadRadius: 8,
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 200,
          left: 40,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.pinkAccent.withOpacity(0.6),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.pinkAccent.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ActionRedBackground extends StatelessWidget {
  const ActionRedBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dark red/thriller themed background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF8B0000), Color(0xFFB71C1C), Color(0xFFD32F2F)],
            ),
          ),
        ),

        // Main thriller movie poster - centered
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            child: const MoviePoster(
              width: 280,
              height: 420,
              title: "THRILLER",
              colors: [Color(0xFFB71C1C), Color(0xFFD32F2F)],
            ),
          ),
        ),

        // Dark atmospheric effects
        Positioned(
          top: 100,
          left: 30,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Colors.red.withOpacity(0.3), Colors.transparent],
              ),
            ),
          ),
        ),

        Positioned(
          top: 250,
          right: 50,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.deepOrange.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class WartimeBackground extends StatelessWidget {
  const WartimeBackground({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // War/historical themed background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF263238), Color(0xFF37474F), Color(0xFF455A64)],
            ),
          ),
        ),

        // Main war movie poster - centered
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            child: const MoviePoster(
              width: 280,
              height: 420,
              title: "1917",
              colors: [Color(0xFF5D4037), Color(0xFF8D6E63)],
            ),
          ),
        ),

        // 1917 text overlay - more subtle
        Center(
          child: Text(
            '1917',
            style: TextStyle(
              fontSize: 150,
              fontWeight: FontWeight.bold,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
        ),

        // War atmosphere effects
        Positioned(
          top: 120,
          left: 40,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.withOpacity(0.2),
            ),
          ),
        ),

        Positioned(
          top: 280,
          right: 60,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blueGrey.withOpacity(0.15),
            ),
          ),
        ),
      ],
    );
  }
}
