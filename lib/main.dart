import 'package:flutter/material.dart';
import 'pagina1.dart';
import 'pagina2.dart';

void main() => runApp(const ExamenApp());

class ExamenApp extends StatelessWidget {
  const ExamenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Solución Examen',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeView(),
      routes: {
        '/perfil': (context) => const PerfilView(),
      },
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejercicios del Examen")),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E1P5())),
            child: const Text("E1 - P5: Clases y Abstracción"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E1P6())),
            child: const Text("E1 - P6: Asincronía"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E1P7())),
            child: const Text("E1 - P7: Estructura de UI"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E2P5())),
            child: const Text("E2 - P5: Enhanced Enums"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E2P6())),
            child: const Text("E2 - P6: Navegación y Datos"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const E2P7())),
            child: const Text("E2 - P7: Composición Stateless"),
          ),
        ],
      ),
    );
  }
}

class PerfilView extends StatelessWidget {
  const PerfilView({super.key});
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Usuario?;
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil")),
      body: Center(child: Text("Usuario: ${args?.nombre}, Edad: ${args?.edad}")),
    );
  }
}