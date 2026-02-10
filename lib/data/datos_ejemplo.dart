import 'package:flutter/material.dart';
import '../models/plato.dart';
import '../models/pedido.dart';
import '../models/reserva.dart';

/// Datos de ejemplo para la aplicación

// Lista de platos del menú con imágenes y categorías
final List<Plato> platosMenu = [
  // Entrantes
  Plato(
    nombre: 'Ensalada César',
    descripcion: 'Ensalada fresca con pollo, crutones y aderezo césar',
    precio: 9.99,
    icono: Icons.eco,
    imagenUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
    colorFondo: const Color(0xFFE5FFE5),
    categoria: CategoriaPlato.entrantes,
  ),
  // Principales
  Plato(
    nombre: 'Pizza Margarita',
    descripcion: 'Deliciosa pizza con tomate, mozzarella y albahaca fresca',
    precio: 12.99,
    icono: Icons.local_pizza,
    imagenUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
    colorFondo: const Color(0xFFFFE5E5),
    categoria: CategoriaPlato.principales,
  ),
  Plato(
    nombre: 'Pasta Carbonara',
    descripcion: 'Pasta cremosa con panceta, huevo y queso parmesano',
    precio: 11.50,
    icono: Icons.restaurant,
    imagenUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=400',
    colorFondo: const Color(0xFFFFF4E5),
    categoria: CategoriaPlato.principales,
  ),
  Plato(
    nombre: 'Pollo al Horno',
    descripcion: 'Pollo asado con hierbas y acompañado de verduras',
    precio: 13.50,
    icono: Icons.set_meal,
    imagenUrl: 'https://images.unsplash.com/photo-1532550907401-a78c3e9b0b1d?w=400',
    colorFondo: const Color(0xFFFFF0E5),
    categoria: CategoriaPlato.principales,
  ),
  // Postres
  Plato(
    nombre: 'Tiramisú',
    descripcion: 'Postre italiano con café, mascarpone y cacao',
    precio: 7.50,
    icono: Icons.cake,
    imagenUrl: 'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?w=400',
    colorFondo: const Color(0xFFF0E5FF),
    categoria: CategoriaPlato.postres,
  ),
];

// Lista de pedidos de ejemplo
final List<Pedido> pedidosEjemplo = [
  Pedido(
    numeroPedido: 'PED-001',
    fecha: DateTime.now().subtract(const Duration(days: 2)),
    estado: EstadoPedido.entregado,
    total: 45.48,
    items: [
      ItemPedido(nombrePlato: 'Pizza Margarita', cantidad: 2, precioUnitario: 12.99),
      ItemPedido(nombrePlato: 'Ensalada César', cantidad: 1, precioUnitario: 9.99),
      ItemPedido(nombrePlato: 'Tiramisú', cantidad: 1, precioUnitario: 7.50),
    ],
  ),
  Pedido(
    numeroPedido: 'PED-002',
    fecha: DateTime.now().subtract(const Duration(hours: 5)),
    estado: EstadoPedido.enCamino,
    total: 24.99,
    items: [
      ItemPedido(nombrePlato: 'Pasta Carbonara', cantidad: 1, precioUnitario: 11.50),
      ItemPedido(nombrePlato: 'Pizza Margarita', cantidad: 1, precioUnitario: 12.99),
    ],
  ),
  Pedido(
    numeroPedido: 'PED-003',
    fecha: DateTime.now().subtract(const Duration(minutes: 30)),
    estado: EstadoPedido.enPreparacion,
    total: 13.50,
    items: [
      ItemPedido(nombrePlato: 'Pollo al Horno', cantidad: 1, precioUnitario: 13.50),
    ],
  ),
];

// Lista de reservas de ejemplo
final List<Reserva> reservasEjemplo = [
  Reserva(
    id: 'RES-001',
    fechaHora: DateTime.now().add(const Duration(days: 2)),
    numeroPersonas: 4,
    nombre: 'Juan Pérez',
  ),
  Reserva(
    id: 'RES-002',
    fechaHora: DateTime.now().add(const Duration(days: 5)),
    numeroPersonas: 2,
    nombre: 'María García',
  ),
  Reserva(
    id: 'RES-003',
    fechaHora: DateTime.now().add(const Duration(days: 7)),
    numeroPersonas: 6,
    nombre: 'Carlos López',
  ),
];
