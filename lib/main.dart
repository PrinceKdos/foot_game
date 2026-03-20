import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foot_game/chargement.dart';

void main() {
  // S'assure que les services Flutter sont initialisés
  WidgetsFlutterBinding.ensureInitialized();
  
  // Bloque l'orientation en mode portrait uniquement
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FOOTBALL GAME",
      home: LoadingPage(),
    );
  }
}
