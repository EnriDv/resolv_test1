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

class E2P5 extends StatelessWidget {
  const E2P5({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E2 - P5: Enhanced Enum")),
      body: Center(child: Text(EstadoPedido.enviado.descripcion())),
    );
  }
}
