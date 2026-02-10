import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/detalle_pedido_screen.dart';
import 'providers/carrito_provider.dart';
import 'providers/reservas_provider.dart';
import 'providers/seleccion_provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CarritoProvider()),
        ChangeNotifierProvider(create: (_) => ReservasProvider()),
        ChangeNotifierProvider(create: (_) => SeleccionProvider()),
      ],
      child: MaterialApp(
        title: 'Mi Restaurante',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
        ),
        // Configurar rutas nombradas
        routes: {
          '/': (context) => const HomeScreen(),
          '/detalle-pedido': (context) => const DetallePedidoScreen(),
        },
        initialRoute: '/',
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
