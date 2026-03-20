import 'package:flutter/material.dart';
import 'package:foot_game/page_daccueil.dart';
import 'dart:async';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    Timer( Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AccueilPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // On peut mettre un logo ici
            Icon(
              Icons.sports_soccer,
              size: 100,
              color: Colors.white,
            ),
            SizedBox(height: 20),
            Text(
              "FOOTBALL GAME",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            // Barre de chargement circulaire
            const CircularProgressIndicator(
              color: Colors.white,
            ),
            const SizedBox(height: 15),
            const Text(
              "Chargement...",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
