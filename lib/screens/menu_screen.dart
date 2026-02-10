import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../data/datos_ejemplo.dart';
import '../models/plato.dart';
import '../widgets/plato_card.dart';
import '../providers/carrito_provider.dart';
import '../providers/seleccion_provider.dart';

/// Pantalla que muestra el menú de platos con búsqueda y filtros
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchController = TextEditingController();
  CategoriaPlato? _categoriaFiltro;
  String _busqueda = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Plato> _filtrarPlatos() {
    return platosMenu.where((plato) {
      // Filtro por categoría
      if (_categoriaFiltro != null && plato.categoria != _categoriaFiltro) {
        return false;
      }
      // Filtro por búsqueda
      if (_busqueda.isNotEmpty) {
        final busquedaLower = _busqueda.toLowerCase();
        return plato.nombre.toLowerCase().contains(busquedaLower) ||
            plato.descripcion.toLowerCase().contains(busquedaLower);
      }
      return true;
    }).toList();
  }


  Future<void> _compartirPlatosSeleccionados(SeleccionProvider seleccionProvider) async {
    if (seleccionProvider.platosSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona al menos un plato para compartir'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      );
      return;
    }

    final buffer = StringBuffer();
    buffer.writeln('🍽️ Platos seleccionados de Mi Restaurante');
    buffer.writeln('');
    
    for (final plato in seleccionProvider.platosSeleccionados) {
      buffer.writeln('${plato.nombre} - \$${plato.precio.toStringAsFixed(2)}');
      buffer.writeln('${plato.descripcion}');
      buffer.writeln('');
    }
    
    buffer.writeln('¡Ven a disfrutar de nuestra deliciosa comida!');
    
    final textoCompartir = buffer.toString();

    try {
      await Share.share(
        textoCompartir,
        subject: 'Platos del Restaurante',
      );
      seleccionProvider.desactivarModoSeleccion();
    } catch (e) {
      // Si share_plus falla, mostrar el texto en un diálogo para copiar
      if (mounted) {
        _mostrarDialogoCopiar(textoCompartir, seleccionProvider);
      }
    }
  }

  void _mostrarDialogoCopiar(String texto, SeleccionProvider seleccionProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Compartir platos'),
        content: SingleChildScrollView(
          child: SelectableText(texto),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: texto));
              Navigator.pop(context);
              seleccionProvider.desactivarModoSeleccion();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Texto copiado al portapapeles'),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copiar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              seleccionProvider.desactivarModoSeleccion();
            },
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final carritoProvider = Provider.of<CarritoProvider>(context);
    final seleccionProvider = Provider.of<SeleccionProvider>(context);
    final platosFiltrados = _filtrarPlatos();

    return Scaffold(
      bottomNavigationBar: seleccionProvider.modoSeleccion
          ? Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 12,
                bottom: 12 + MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${seleccionProvider.cantidadSeleccionados} ${seleccionProvider.cantidadSeleccionados == 1 ? 'plato seleccionado' : 'platos seleccionados'}',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () => _compartirPlatosSeleccionados(seleccionProvider),
                    icon: const Icon(Icons.check),
                    label: const Text('Compartir'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
      body: Column(
        children: [
          // Barra de búsqueda
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar platos...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _busqueda.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _busqueda = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value) {
                setState(() {
                  _busqueda = value;
                });
              },
            ),
          ),
          // Filtros por categoría
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildChipFiltro('Todos', null),
                const SizedBox(width: 8),
                _buildChipFiltro('Entrantes', CategoriaPlato.entrantes),
                const SizedBox(width: 8),
                _buildChipFiltro('Principales', CategoriaPlato.principales),
                const SizedBox(width: 8),
                _buildChipFiltro('Postres', CategoriaPlato.postres),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Lista de platos
          Expanded(
            child: platosFiltrados.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No se encontraron platos',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Intenta con otros términos de búsqueda',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: platosFiltrados.length,
                    itemBuilder: (context, index) {
                      final plato = platosFiltrados[index];
                      final cantidadEnCarrito = carritoProvider.carrito.cantidadDePlato(plato);

                      return PlatoCard(
                        plato: plato,
                        cantidadEnCarrito: cantidadEnCarrito,
                        modoSeleccion: seleccionProvider.modoSeleccion,
                        estaSeleccionado: seleccionProvider.estaSeleccionado(plato),
                        onToggleSeleccion: () {
                          seleccionProvider.toggleSeleccion(plato);
                        },
                        onAgregarAlCarrito: () {
                          if (!seleccionProvider.modoSeleccion) {
                            carritoProvider.agregarAlCarrito(plato);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${plato.nombre} agregado al carrito'),
                                duration: const Duration(seconds: 2),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildChipFiltro(String label, CategoriaPlato? categoria) {
    final isSelected = _categoriaFiltro == categoria;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _categoriaFiltro = selected ? categoria : null;
        });
      },
      selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
      checkmarkColor: Theme.of(context).primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? Theme.of(context).primaryColor : Colors.grey[700],
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}
