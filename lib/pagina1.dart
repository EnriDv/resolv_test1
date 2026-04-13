import 'package:flutter/material.dart';

// Pregunta 5
abstract class Autenticador {
  void login(String user, String pass);
}

class GoogleAuth implements Autenticador {
  @override
  void login(String user, String pass) {
    print("Conectando con Google...");
  }
}

class E1P5 extends StatelessWidget {
  const E1P5({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E1 - P5: Autenticador")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => GoogleAuth().login("admin", "1234"),
          child: const Text("Probar Login (Ver Consola)"),
        ),
      ),
    );
  }
}

