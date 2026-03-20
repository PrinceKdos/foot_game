import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

class PageGame extends StatefulWidget {
  const PageGame({super.key});

  @override
  State<PageGame> createState() => _PageGameState();
}

class _PageGameState extends State<PageGame> {
  int positionBonneReponse = 1;
  int score = 0;
  int vies = 5;
  int meilleurScore = 0;
  Timer? _timer;

  // Structure propre pour associer noms et images
  final List<Map<String, String>> joueurs = [
    {'name': 'Rodrigo Goes', 'image': 'assets/images/image1_.png'},
    {'name': 'Cristiano Ronaldo', 'image': 'assets/images/image2.png'},
    {'name': 'Diego Maradona', 'image': 'assets/images/image3.png'},
    {'name': 'Kylian Mbappé', 'image': 'assets/images/image4.png'},
    {'name': 'Lamine Yamal', 'image': 'assets/images/image5.png'},
    {'name': 'Lionel Messi', 'image': 'assets/images/image6.png'},
    {'name': 'Phil Foden', 'image': 'assets/images/image7.png'},
    {'name': 'Zinedine Zidane', 'image': 'assets/images/image8.png'},
    {'name': 'Neymar Jr', 'image': 'assets/images/image9.png'},
  ];

  void nouveauJeu() {
    setState(() {
      positionBonneReponse = Random().nextInt(9) + 1;
    });
  }

  @override
  void initState() {
    super.initState();
    nouveauJeu(); // Initialise une position de départ
    _timer = Timer.periodic( Duration(seconds: 3), (t) {
      nouveauJeu();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildCadre({required int numeroCadre}) {
    final joueur = joueurs[numeroCadre - 1];
    final bool estLaCible = positionBonneReponse == numeroCadre;

    return Expanded(
      child: AspectRatio(
        // Ratio portrait : Largeur / Hauteur (ex: 0.7 pour un format élancé)
        aspectRatio: 0.7,
        child: InkWell(
          onTap: () {
            setState(() {
              if (estLaCible) {
                score += 10;
              } else {
                score -= 5;
                if (score < 0) score = 0;
                vies--;
                if (vies <= 0) {
                  if (score > meilleurScore) {
                    meilleurScore = score;
                  }
                  vies = 5;
                  score = 0;
                }
              }
              nouveauJeu();
            });
          },
          child: Container(
            margin: EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),

              boxShadow: estLaCible
                  ? [BoxShadow(color: Colors.green.withValues(alpha: 0.3), blurRadius: 8)]
                  : [],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                joueur['image']!,
                // BoxFit.cover remplit le cadre portrait sans déformer l'image
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Nom du joueur qu'il faut trouver
    String nomATrouver = joueurs[positionBonneReponse - 1]['name']!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("FOOTBALL GAME"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Section Score et Question
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text("Score: $score", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("Vies: $vies", style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                    Text("Top: $meilleurScore", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  "Où est $nomATrouver ?",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: Colors.blueGrey),
                ),
              ],
            ),
          ),

          // Grille de jeu
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(children: [_buildCadre(numeroCadre: 1), _buildCadre(numeroCadre: 2), _buildCadre(numeroCadre: 3)]),
                    ),
                    Expanded(
                      child: Row(children: [_buildCadre(numeroCadre: 4), _buildCadre(numeroCadre: 5), _buildCadre(numeroCadre: 6)]),
                    ),
                    Expanded(
                      child: Row(children: [_buildCadre(numeroCadre: 7), _buildCadre(numeroCadre: 8), _buildCadre(numeroCadre: 9)]),
                    ),
                  ],
                )),
            ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
