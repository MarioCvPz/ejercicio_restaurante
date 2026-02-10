/// Modelo de datos para una reserva
class Reserva {
  final String id;
  final DateTime fechaHora;
  final int numeroPersonas;
  final String nombre;

  Reserva({
    required this.id,
    required this.fechaHora,
    required this.numeroPersonas,
    required this.nombre,
  });
}
