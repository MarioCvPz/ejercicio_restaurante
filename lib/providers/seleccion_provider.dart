import 'package:flutter/material.dart';
import '../models/plato.dart';

/// Provider para gestionar la selección de platos para compartir
class SeleccionProvider extends ChangeNotifier {
  bool _modoSeleccion = false;
  final Set<Plato> _platosSeleccionados = {};

  bool get modoSeleccion => _modoSeleccion;
  Set<Plato> get platosSeleccionados => Set.unmodifiable(_platosSeleccionados);
  int get cantidadSeleccionados => _platosSeleccionados.length;

  void activarModoSeleccion() {
    _modoSeleccion = true;
    _platosSeleccionados.clear();
    notifyListeners();
  }

  void desactivarModoSeleccion() {
    _modoSeleccion = false;
    _platosSeleccionados.clear();
    notifyListeners();
  }

  void toggleSeleccion(Plato plato) {
    if (_platosSeleccionados.contains(plato)) {
      _platosSeleccionados.remove(plato);
    } else {
      _platosSeleccionados.add(plato);
    }
    notifyListeners();
  }

  bool estaSeleccionado(Plato plato) {
    return _platosSeleccionados.contains(plato);
  }

  void limpiarSeleccion() {
    _platosSeleccionados.clear();
    notifyListeners();
  }
}
