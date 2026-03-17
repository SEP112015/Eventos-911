import 'package:flutter/material.dart';
import 'screens/lista_eventos_screen.dart';

void main() {
  runApp(const App911Eventos());
}

class App911Eventos extends StatelessWidget {
  const App911Eventos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eventos 911',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const ListaEventosScreen(),
    );
  }
}