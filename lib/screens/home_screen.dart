import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'menu_screen.dart';
import 'mis_pedidos_screen.dart';
import 'reservas_screen.dart';
import 'carrito_screen.dart';
import '../providers/carrito_provider.dart';
import '../providers/seleccion_provider.dart';

/// Pantalla principal con Scaffold, Drawer, BottomNavigationBar y FAB
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MenuScreen(),
    const MisPedidosScreen(),
    const ReservasScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _navegarDesdeDrawer(int tabIndex) {
    Navigator.pop(context); // Cerrar el drawer
    setState(() {
      _currentIndex = tabIndex;
    });
    // Mostrar SnackBar de confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navegando a ${_getNombreTab(tabIndex)}'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  String _getNombreTab(int index) {
    switch (index) {
      case 0:
        return 'Menú';
      case 1:
        return 'Mis Pedidos';
      case 2:
        return 'Reservas';
      default:
        return '';
    }
  }

  void _mostrarConfiguracion() {
    Navigator.pop(context); // Cerrar el drawer
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configuración - Próximamente'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }

  void _mostrarInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mi Restaurante'),
        content: const Text(
          'Bienvenido a nuestra aplicación de restaurante.\n\n'
          'Aquí puedes ver nuestro menú, realizar pedidos y gestionar tus reservas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _abrirCarrito() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CarritoScreen(),
      ),
    );
  }

  void _toggleModoCompartir() {
    final seleccionProvider = Provider.of<SeleccionProvider>(context, listen: false);
    if (seleccionProvider.modoSeleccion) {
      seleccionProvider.desactivarModoSeleccion();
    } else {
      seleccionProvider.activarModoSeleccion();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CarritoProvider, SeleccionProvider>(
      builder: (context, carritoProvider, seleccionProvider, child) {
        final totalItems = carritoProvider.carrito.totalItems;
        final modoSeleccion = seleccionProvider.modoSeleccion && _currentIndex == 0;
        
        return Scaffold(
          appBar: AppBar(
            title: const Text('Mi Restaurante'),
            actions: [
              // Botón de compartir/X (solo en la pantalla de menú)
              if (_currentIndex == 0)
                IconButton(
                  icon: Icon(modoSeleccion ? Icons.close : Icons.share),
                  onPressed: _toggleModoCompartir,
                  tooltip: modoSeleccion ? 'Cancelar selección' : 'Compartir menú',
                ),
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: _abrirCarrito,
                    tooltip: 'Carrito',
                  ),
                  if (totalItems > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '$totalItems',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.info_outline),
                onPressed: _mostrarInfo,
                tooltip: 'Información',
              ),
            ],
          ),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 160 + MediaQuery.of(context).padding.top,
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: MediaQuery.of(context).padding.top,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Theme.of(context).primaryColor,
                    Theme.of(context).primaryColor.withOpacity(0.8),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Mi Restaurante',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Menú de navegación',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: const Icon(Icons.restaurant_menu),
                    title: const Text('Ver Menú'),
                    onTap: () => _navegarDesdeDrawer(0),
                  ),
                  ListTile(
                    leading: const Icon(Icons.shopping_bag),
                    title: const Text('Mis Pedidos'),
                    onTap: () => _navegarDesdeDrawer(1),
                  ),
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Reservas'),
                    onTap: () => _navegarDesdeDrawer(2),
                  ),
                ],
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text('Configuración'),
                    onTap: () => _mostrarConfiguracion(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menú',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Mis Pedidos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Reservas',
          ),
        ],
      ),
          floatingActionButton: (!modoSeleccion)
              ? (totalItems > 0
                  ? Stack(
                      clipBehavior: Clip.none,
                      children: [
                        FloatingActionButton.extended(
                          onPressed: _abrirCarrito,
                          tooltip: 'Ver Carrito',
                          icon: const Icon(Icons.shopping_cart),
                          label: Text('Carrito ($totalItems)'),
                        ),
                        Positioned(
                          right: -4,
                          top: -4,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 24,
                              minHeight: 24,
                            ),
                            child: Center(
                              child: Text(
                                '$totalItems',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : FloatingActionButton(
                      onPressed: () {
                        setState(() {
                          _currentIndex = 0;
                        });
                      },
                      tooltip: 'Ver Menú',
                      child: const Icon(Icons.restaurant_menu),
                    ))
              : null,
        );
      },
    );
  }
}
