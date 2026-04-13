import 'package:flutter/material.dart';

// Pregunta 5
enum EstadoPedido {
  pendiente,
  enviado,
  entregado;

  String descripcion() {
    switch (this) {
      case EstadoPedido.pendiente:
        return "Su pedido está pendiente";
      case EstadoPedido.enviado:
        return "Su pedido está en camino";
      case EstadoPedido.entregado:
        return "Su pedido fue entregado";
    }
  }
}

class E2P5 extends StatefulWidget {
  const E2P5({super.key});
  @override
  State<E2P5> createState() => _E2P5State();
}

class _E2P5State extends State<E2P5> {
  EstadoPedido _estadoActual = EstadoPedido.pendiente;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E2 - P5: Enhanced Enum")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                _estadoActual.descripcion(),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 8.0,
              children: EstadoPedido.values.map((estado) {
                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _estadoActual = estado;
                    });
                  },
                  child: Text(estado.name.toUpperCase()),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// Pregunta 6
class Usuario {
  final String nombre;
  final int edad;
  Usuario({required this.nombre, required this.edad});
}

class E2P6 extends StatelessWidget {
  const E2P6({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E2 - P6: Navegación")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
                context,
                '/perfil',
                arguments: Usuario(nombre: 'Enrique', edad: 22)
            );
          },
          child: const Text("Ir a Perfil"),
        ),
      ),
    );
  }
}

// Pregunta 7
class E2P7 extends StatelessWidget {
  final String nombreProducto = "Teclado Mecánico";
  final bool isOferta = true;

  const E2P7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tienda")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              nombreProducto,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            isOferta ? const Icon(Icons.local_offer, color: Colors.red) : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}