/// Modelo de datos para un pedido
class Pedido {
  final String numeroPedido;
  final DateTime fecha;
  final EstadoPedido estado;
  final double total;
  final List<ItemPedido> items;

  Pedido({
    required this.numeroPedido,
    required this.fecha,
    required this.estado,
    required this.total,
    required this.items,
  });
}

/// Estado del pedido
enum EstadoPedido {
  enPreparacion,
  enCamino,
  entregado,
}

/// Item individual dentro de un pedido
class ItemPedido {
  final String nombrePlato;
  final int cantidad;
  final double precioUnitario;

  ItemPedido({
    required this.nombrePlato,
    required this.cantidad,
    required this.precioUnitario,
  });

  double get subtotal => cantidad * precioUnitario;
}
