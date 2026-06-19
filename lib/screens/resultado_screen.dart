import 'package:flutter/material.dart';
import '../models/producto.dart';
import 'historial_screen.dart';
import 'productos_screen.dart';

class ResultadoScreen extends StatelessWidget {
  final String estado;
  final Producto producto;

  const ResultadoScreen({
    super.key,
    required this.estado,
    required this.producto,
  });

  bool get _aprobado => estado == 'APROBADO';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ícono de resultado
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                child: Icon(
                  _aprobado ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  size: 100,
                  color: _aprobado ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 24),

              // Estado
              Text(
                _aprobado ? '¡Pago aprobado!' : 'Pago rechazado',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: _aprobado ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                _aprobado
                    ? 'Tu compra fue procesada correctamente.'
                    : 'No se pudo procesar el pago. Intenta de nuevo.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 32),

              // Resumen de la transacción
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    _fila('Producto', producto.nombre),
                    const Divider(height: 20),
                    _fila(
                      'Total',
                      '\$${producto.precio.toStringAsFixed(2)}',
                      bold: true,
                    ),
                    const Divider(height: 20),
                    _fila(
                      'Estado',
                      estado,
                      color: _aprobado ? Colors.green : Colors.red,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Botón historial
              FilledButton.icon(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HistorialScreen(),
                  ),
                ),
                icon: const Icon(Icons.history),
                label: const Text('Ver historial de pagos'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),

              const SizedBox(height: 12),

              // Botón volver al inicio
              OutlinedButton.icon(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProductosScreen(),
                  ),
                  (_) => false,
                ),
                icon: const Icon(Icons.store),
                label: const Text('Volver a productos'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fila(String label, String valor, {bool bold = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(
          valor,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            color: color,
          ),
        ),
      ],
    );
  }
}