import 'package:flutter/material.dart';
import '../models/pedido.dart';

/// Widget personalizado para mostrar una tarjeta de pedido
class PedidoCard extends StatelessWidget {
  final Pedido pedido;
  final VoidCallback onVerDetalles;

  const PedidoCard({
    super.key,
    required this.pedido,
    required this.onVerDetalles,
  });

  Color _getColorEstado(EstadoPedido estado) {
    switch (estado) {
      case EstadoPedido.enPreparacion:
        return Colors.red;
      case EstadoPedido.enCamino:
        return Colors.orange;
      case EstadoPedido.entregado:
        return Colors.green;
    }
  }

  IconData _getIconoEstado(EstadoPedido estado) {
    switch (estado) {
      case EstadoPedido.enPreparacion:
        return Icons.access_time;
      case EstadoPedido.enCamino:
        return Icons.delivery_dining;
      case EstadoPedido.entregado:
        return Icons.check_circle;
    }
  }

  String _getTextoEstado(EstadoPedido estado) {
    switch (estado) {
      case EstadoPedido.enPreparacion:
        return 'En preparación';
      case EstadoPedido.enCamino:
        return 'En camino';
      case EstadoPedido.entregado:
        return 'Entregado';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorEstado = _getColorEstado(pedido.estado);
    final iconoEstado = _getIconoEstado(pedido.estado);
    final textoEstado = _getTextoEstado(pedido.estado);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorEstado.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pedido ${pedido.numeroPedido}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 14,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatearFecha(pedido.fecha),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: colorEstado,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: colorEstado.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(iconoEstado, size: 18, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          textoEstado,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 20,
                    color: Colors.grey[700],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${pedido.items.length} ${pedido.items.length == 1 ? 'plato' : 'platos'}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '\$${pedido.total.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onVerDetalles,
                  icon: const Icon(Icons.visibility),
                  label: const Text('Ver Detalles'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatearFecha(DateTime fecha) {
    return '${fecha.day}/${fecha.month}/${fecha.year} ${fecha.hour}:${fecha.minute.toString().padLeft(2, '0')}';
  }
}
