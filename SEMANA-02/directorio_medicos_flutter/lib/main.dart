import 'package:flutter/material.dart';
import 'screens/directorio_screen.dart';

void main() {
  runApp(const DirectorioMedicosApp());
}

class DirectorioMedicosApp extends StatelessWidget {
  const DirectorioMedicosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Directorio de Médicos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DirectorioScreen(),
    );
  }
}