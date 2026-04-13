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

        ],
      ),
    );
  }
}
