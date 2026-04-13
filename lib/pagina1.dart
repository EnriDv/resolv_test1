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
          onPressed: () {
            GoogleAuth().login("admin", "1234");
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Conectando con Google...")),
            );
          },
          child: const Text("Probar Login"),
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
    final double monto = 150.5;
    final String moneda = "USD";

    return Scaffold(
      appBar: AppBar(title: const Text("E1 - P6: Asincronía")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                "Monto a enviar: $monto",
                style: const TextStyle(fontSize: 18)
            ),
            const SizedBox(height: 8),
            Text(
                "Moneda: $moneda",
                style: const TextStyle(fontSize: 18)
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async {
                String resultado = await procesarPago(monto, moneda);

                if(context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(resultado))
                  );
                }
              },
              child: const Text("Procesar Pago"),
            ),
          ],
        ),
      ),
    );
  }
}

//Pregunta 7

class E1P7 extends StatefulWidget {
  const E1P7({super.key});
  @override
  State<E1P7> createState() => _E1P7State();
}

class _E1P7State extends State<E1P7> {
  bool activo = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E1 - P7: UI Activo/Inactivo")),
      body: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [Icon(Icons.home), Icon(Icons.settings)],
          ),
          const Spacer(),
          Text(activo ? "Activo" : "Inactivo", style: const TextStyle(fontSize: 24)),
          ElevatedButton(
            onPressed: () => setState(() => activo = !activo),
            child: const Text("Cambiar Estado"),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}