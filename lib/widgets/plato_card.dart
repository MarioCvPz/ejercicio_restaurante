import 'package:flutter/material.dart';
import '../models/plato.dart';

/// Widget personalizado para mostrar una tarjeta de plato con imagen
class PlatoCard extends StatelessWidget {
  final Plato plato;
  final VoidCallback onAgregarAlCarrito;
  final int cantidadEnCarrito;
  final bool modoSeleccion;
  final bool estaSeleccionado;
  final VoidCallback? onToggleSeleccion;

  const PlatoCard({
    super.key,
    required this.plato,
    required this.onAgregarAlCarrito,
    this.cantidadEnCarrito = 0,
    this.modoSeleccion = false,
    this.estaSeleccionado = false,
    this.onToggleSeleccion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: plato.colorFondo.withOpacity(0.3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del plato
              Stack(
                children: [
                  SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: modoSeleccion ? onToggleSeleccion : null,
                      child: Stack(
                        children: [
                          Image.network(
                            plato.imagenUrl,
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 180,
                                width: double.infinity,
                                color: plato.colorFondo,
                                child: Icon(
                                  plato.icono,
                                  size: 60,
                                  color: Colors.grey[400],
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: 180,
                                width: double.infinity,
                                color: plato.colorFondo,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                ),
                              );
                            },
                          ),
                          if (modoSeleccion)
                            Container(
                              height: 180,
                              width: double.infinity,
                              color: estaSeleccionado
                                  ? Colors.blue.withOpacity(0.3)
                                  : Colors.black.withOpacity(0.1),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (modoSeleccion)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: GestureDetector(
                        onTap: onToggleSeleccion,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: estaSeleccionado
                                ? Theme.of(context).primaryColor
                                : Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: estaSeleccionado
                                  ? Theme.of(context).primaryColor
                                  : Colors.grey,
                              width: 2,
                            ),
                          ),
                          child: estaSeleccionado
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 20,
                                )
                              : null,
                        ),
                      ),
                    ),
                  if (!modoSeleccion && cantidadEnCarrito > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$cantidadEnCarrito',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              // Información del plato
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            plato.nombre,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '\$${plato.precio.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      plato.descripcion,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        height: 1.4,
                      ),
                    ),
                    if (!modoSeleccion) ...[
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: onAgregarAlCarrito,
                          icon: const Icon(Icons.add_shopping_cart),
                          label: Text(cantidadEnCarrito > 0
                              ? 'Agregar más'
                              : 'Agregar al Carrito'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
