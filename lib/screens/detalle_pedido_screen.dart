import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/carrito_provider.dart';

/// Pantalla que muestra los detalles completos de un pedido
class DetallePedidoScreen extends StatelessWidget {
  const DetallePedidoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtener el número de pedido desde los argumentos
    final String? numeroPedido = ModalRoute.of(context)?.settings.arguments as String?;

    if (numeroPedido == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('No se proporcionó número de pedido')),
      );
    }

    final carritoProvider = Provider.of<CarritoProvider>(context, listen: false);
    
    // Buscar el pedido
    final pedidoIndex = carritoProvider.pedidos.indexWhere(
      (p) => p.numeroPedido == numeroPedido,
    );

    if (pedidoIndex == -1) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Pedido no encontrado')),
      );
    }

    final pedido = carritoProvider.pedidos[pedidoIndex];

    // Calcular subtotal, impuestos y total
    final subtotal = pedido.items.fold<double>(
      0,
      (sum, item) => sum + item.subtotal,
    );
    final impuestos = subtotal * 0.10; // 10% de impuestos
    final total = subtotal + impuestos;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pedido ${pedido.numeroPedido}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Lista de platos
                const Text(
                  'Platos del pedido:',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...pedido.items.map((item) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        title: Text(
                          item.nombrePlato,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            'Cantidad: ${item.cantidad} × \$${item.precioUnitario.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ),
                        trailing: Text(
                          '\$${item.subtotal.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    )),
                const SizedBox(height: 24),
                // Resumen de precios
                Card(
                  elevation: 3,
                  color: Colors.grey[50],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildPrecioLinea('Subtotal:', subtotal),
                        const SizedBox(height: 12),
                        _buildPrecioLinea('Impuestos (10%):', impuestos),
                        const Divider(height: 24),
                        _buildPrecioLinea(
                          'Total:',
                          total,
                          isTotal: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Botón volver
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Regresando a Mis Pedidos'),
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrecioLinea(String label, double valor, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          '\$${valor.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: FontWeight.bold,
            color: isTotal ? Colors.green[700] : null,
          ),
        ),
      ],
    );
  }
}
