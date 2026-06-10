// Pantalla para registrar una tarjeta de pago dentro de la app.
import 'package:flutter/material.dart';
import 'tarjeta_global.dart';

// Widget principal del formulario de tarjeta.
class TarjetaPage extends StatefulWidget {
  const TarjetaPage({super.key});

  @override
  State<TarjetaPage> createState() => _TarjetaPageState();
}

// Estado que administra campos, validacion simple y guardado local.
class _TarjetaPageState extends State<TarjetaPage> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController numeroController = TextEditingController();
  final TextEditingController vencimientoController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  @override
  void dispose() {
    nombreController.dispose();
    numeroController.dispose();
    vencimientoController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  void guardarTarjeta() {
    if (nombreController.text.isNotEmpty &&
        numeroController.text.isNotEmpty &&
        vencimientoController.text.isNotEmpty &&
        cvvController.text.isNotEmpty) {
      TarjetaGlobal.agregarTarjeta(
        Tarjeta(
          nombre: nombreController.text,
          numero: numeroController.text,
          vencimiento: vencimientoController.text,
          cvv: cvvController.text,
        ),
      );

      Navigator.pop(context); //vuelve a métodos de pago
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Tarjeta")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration:
                  const InputDecoration(labelText: "Nombre del titular"),
            ),
            TextField(
              controller: numeroController,
              decoration:
                  const InputDecoration(labelText: "Número de tarjeta"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: vencimientoController,
              decoration:
                  const InputDecoration(labelText: "Fecha de vencimiento (MM/AA)"),
            ),
            TextField(
              controller: cvvController,
              decoration: const InputDecoration(labelText: "CVV"),
              obscureText: true,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: guardarTarjeta,
              child: const Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}
