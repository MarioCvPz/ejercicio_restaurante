import 'package:flutter/material.dart';

/// Categorías de platos
enum CategoriaPlato {
  entrantes,
  principales,
  postres,
}

/// Modelo de datos para un plato del menú
class Plato {
  final String nombre;
  final String descripcion;
  final double precio;
  final IconData icono;
  final String imagenUrl;
  final Color colorFondo;
  final CategoriaPlato categoria;

  Plato({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.icono,
    required this.imagenUrl,
    required this.colorFondo,
    required this.categoria,
  });
}
