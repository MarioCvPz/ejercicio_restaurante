import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/pedido_card.dart';
import '../providers/carrito_provider.dart';

/// Pantalla que muestra el historial de pedidos
class MisPedidosScreen extends StatefulWidget {
  const MisPedidosScreen({super.key});

  @override
  State<MisPedidosScreen> createState() => _MisPedidosScreenState();
}

class _MisPedidosScreenState extends State<MisPedidosScreen> {
  @override
  Widget build(BuildContext context) {
    final carritoProvider = Provider.of<CarritoProvider>(context);
    final pedidos = carritoProvider.pedidos;

    if (pedidos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 100,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 24),
            Text(
              'No tienes pedidos aún',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Realiza tu primer pedido desde el menú',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: pedidos.length,
      itemBuilder: (context, index) {
        final pedido = pedidos[index];
        return PedidoCard(
          pedido: pedido,
          onVerDetalles: () {
            Navigator.pushNamed(
              context,
              '/detalle-pedido',
              arguments: pedido.numeroPedido,
            );
          },
        );
      },
    );
  }
}
