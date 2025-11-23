import 'package:finanzas/src/core/models/movimiento.dart';
import 'package:flutter/material.dart';
import 'registro.dart';
import 'movimientos.dart';
import 'resumen.dart';

class PaginaInicio extends StatefulWidget {
  const PaginaInicio({Key? key}) : super(key: key);

  @override
  State<PaginaInicio> createState() => _PaginaInicioState();
}

class _PaginaInicioState extends State<PaginaInicio> {
  // Lista que guarda todos los movimientos financieros
  List<Movimiento> listaMovimientos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(title: const Text('Finanzas Básicas'), centerTitle: true),
      // Cuerpo principal de la página
      body: Container(
        // Imagen de fondo
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade100, Colors.white],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icono principal
                Icon(
                  Icons.account_balance_wallet,
                  size: 100,
                  color: Colors.green.shade700,
                ),
                const SizedBox(height: 20),
                // Título de bienvenida
                const Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 10),
                // Descripción de la app
                const Text(
                  'Controla tus finanzas personales',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                // Descripción de funcionalidades
                _buildFeatureItem(
                  Icons.add_circle,
                  'Registrar Ingresos y Gastos',
                ),
                _buildFeatureItem(Icons.list, 'Ver Historial de Movimientos'),
                _buildFeatureItem(Icons.bar_chart, 'Ver Resumen Financiero'),
                const SizedBox(height: 40),
                // Botón para registrar movimiento
                ElevatedButton.icon(
                  onPressed: () {
                    // Navegar a la página de registro
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            RegistroPage(listaMovimientos: listaMovimientos),
                      ),
                    ).then((_) {
                      // Actualizar la pantalla cuando regresemos
                      setState(() {});
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Registrar Movimiento'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                // Botón para ver movimientos
                OutlinedButton.icon(
                  onPressed: () {
                    // Navegar a la página de movimientos
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MovimientosPage(listaMovimientos: listaMovimientos),
                      ),
                    );
                  },
                  icon: const Icon(Icons.list),
                  label: const Text('Ver Movimientos'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                // Botón para ver resumen
                OutlinedButton.icon(
                  onPressed: () {
                    // Navegar a la página de resumen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ResumenPage(listaMovimientos: listaMovimientos),
                      ),
                    );
                  },
                  icon: const Icon(Icons.bar_chart),
                  label: const Text('Ver Resumen'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget para mostrar cada característica de la app
  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.green),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
