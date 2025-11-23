import 'package:finanzas/src/feature/screens/pagina_inicio.dart';
import 'package:flutter/material.dart';

// Función principal que ejecuta la app
void main() {
  runApp(const FinanzasApp());
}

// Clase principal de la aplicación
class FinanzasApp extends StatelessWidget {
  const FinanzasApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la aplicación
      title: 'Finanzas Básicas',
      // Configuración de colores de la app
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Página inicial que se muestra al abrir la app
      home: const PaginaInicio(),
      // Deshabilitar el banner de debug
      debugShowCheckedModeBanner: false,
    );
  }
}
