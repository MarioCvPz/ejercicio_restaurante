import 'package:flutter/material.dart';
import '../models/reserva.dart';
import '../data/datos_ejemplo.dart';

/// Provider para gestionar las reservas
class ReservasProvider extends ChangeNotifier {
  final List<Reserva> _reservas = List.from(reservasEjemplo);

  List<Reserva> get reservas => List.unmodifiable(_reservas);

  void cancelarReserva(Reserva reserva) {
    _reservas.remove(reserva);
    notifyListeners();
  }

  void restaurarReserva(Reserva reserva) {
    if (!_reservas.contains(reserva)) {
      _reservas.add(reserva);
      notifyListeners();
    }
  }
}
