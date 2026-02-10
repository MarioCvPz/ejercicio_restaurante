import 'package:flutter/material.dart';
import '../models/carrito.dart';
import '../models/pedido.dart';
import '../data/datos_ejemplo.dart';

/// Provider para gestionar el carrito de compras globalmente
class CarritoProvider extends ChangeNotifier {
  final Carrito _carrito = Carrito();
  final List<Pedido> _pedidos = List.from(pedidosEjemplo);

  Carrito get carrito => _carrito;
  List<Pedido> get pedidos => List.unmodifiable(_pedidos);

  void agregarAlCarrito(plato) {
    _carrito.agregarPlato(plato);
    notifyListeners();
  }

  void quitarDelCarrito(plato) {
    _carrito.quitarPlato(plato);
    notifyListeners();
  }

  void eliminarDelCarrito(plato) {
    _carrito.eliminarPlato(plato);
    notifyListeners();
  }

  void limpiarCarrito() {
    _carrito.limpiar();
    notifyListeners();
  }

  Pedido crearPedido() {
    final numeroPedido = 'PED-${String.fromCharCodes(List.generate(3, (_) => 48 + (DateTime.now().millisecondsSinceEpoch % 10)))}';
    final items = _carrito.items.map((item) => ItemPedido(
      nombrePlato: item.plato.nombre,
      cantidad: item.cantidad,
      precioUnitario: item.plato.precio,
    )).toList();

    final subtotal = _carrito.total;
    final impuestos = subtotal * 0.10;
    final total = subtotal + impuestos;

    final nuevoPedido = Pedido(
      numeroPedido: numeroPedido,
      fecha: DateTime.now(),
      estado: EstadoPedido.enPreparacion,
      total: total,
      items: items,
    );

    _pedidos.insert(0, nuevoPedido);
    _carrito.limpiar();
    notifyListeners();
    return nuevoPedido;
  }
}
