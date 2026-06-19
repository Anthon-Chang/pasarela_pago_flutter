import 'package:flutter/material.dart';
import '../models/producto.dart';
import 'resumen_screen.dart';

class ProductosScreen extends StatelessWidget {
  const ProductosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: catalogo.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final producto = catalogo[index];
          return Card(
            elevation: 2,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 8,
              ),
              leading: const CircleAvatar(
                child: Icon(Icons.devices),
              ),
              title: Text(
                producto.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('\$${producto.precio.toStringAsFixed(2)}'),
              trailing: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ResumenScreen(producto: producto),
                    ),
                  );
                },
                child: const Text('Comprar'),
              ),
            ),
          );
        },
      ),
    );
  }
}