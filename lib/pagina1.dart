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

//Pregunta 6
Future<String> procesarPago(double monto, String moneda) async {
  await Future.delayed(const Duration(seconds: 2));
  return "Procesando $monto $moneda";
}

class E1P6 extends StatelessWidget {
  const E1P6({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E1 - P6: Asincronía")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            String resultado = await procesarPago(150.5, "USD");
            if(context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(resultado)));
            }
          },
          child: const Text("Procesar Pago"),
        ),
      ),
    );
  }
}
