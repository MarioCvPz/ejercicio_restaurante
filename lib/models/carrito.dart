import 'plato.dart';

/// Modelo para gestionar el carrito de compras
class CarritoItem {
  final Plato plato;
  int cantidad;

  CarritoItem({
    required this.plato,
    this.cantidad = 1,
  });

  double get subtotal => plato.precio * cantidad;
}

class Carrito {
  final List<CarritoItem> _items = [];

  List<CarritoItem> get items => List.unmodifiable(_items);

  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.cantidad);
  }

  double get total {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  bool get isEmpty => _items.isEmpty;

  void agregarPlato(Plato plato) {
    final index = _items.indexWhere((item) => item.plato.nombre == plato.nombre);
    if (index >= 0) {
      _items[index].cantidad++;
    } else {
      _items.add(CarritoItem(plato: plato));
    }
  }

  void quitarPlato(Plato plato) {
    final index = _items.indexWhere((item) => item.plato.nombre == plato.nombre);
    if (index >= 0) {
      if (_items[index].cantidad > 1) {
        _items[index].cantidad--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  void eliminarPlato(Plato plato) {
    _items.removeWhere((item) => item.plato.nombre == plato.nombre);
  }

  void limpiar() {
    _items.clear();
  }

  int cantidadDePlato(Plato plato) {
    final item = _items.firstWhere(
      (item) => item.plato.nombre == plato.nombre,
      orElse: () => CarritoItem(plato: plato, cantidad: 0),
    );
    return item.cantidad;
  }
}
