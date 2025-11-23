import 'package:finanzas/src/core/models/movimiento.dart';
import 'package:flutter/material.dart';

class ResumenPage extends StatelessWidget {
  // Lista de movimientos para calcular el resumen
  final List<Movimiento> listaMovimientos;

  const ResumenPage({Key? key, required this.listaMovimientos})
    : super(key: key);

  // Función para calcular el total de ingresos
  double calcularTotalIngresos() {
    double total = 0;
    // Recorrer todos los movimientos
    for (var movimiento in listaMovimientos) {
      // Si es un ingreso, sumarlo al total
      if (movimiento.tipo == 'Ingreso') {
        total = total + movimiento.monto;
      }
    }
    return total;
  }

  // Función para calcular el total de gastos
  double calcularTotalGastos() {
    double total = 0;
    // Recorrer todos los movimientos
    for (var movimiento in listaMovimientos) {
      // Si es un gasto, sumarlo al total
      if (movimiento.tipo == 'Gasto') {
        total = total + movimiento.monto;
      }
    }
    return total;
  }

  // Función para calcular el balance (ingresos - gastos)
  double calcularBalance() {
    return calcularTotalIngresos() - calcularTotalGastos();
  }

  @override
  Widget build(BuildContext context) {
    // Calcular los totales
    double totalIngresos = calcularTotalIngresos();
    double totalGastos = calcularTotalGastos();
    double balance = calcularBalance();

    return Scaffold(
      // Barra superior
      appBar: AppBar(title: const Text('Resumen Financiero')),
      // Cuerpo de la página
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Icono decorativo
            Icon(Icons.analytics, size: 80, color: Colors.green.shade300),
            const SizedBox(height: 20),
            // Título
            const Text(
              'Tu Resumen',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            // Tarjeta de Total Ingresos
            _buildResumenCard(
              'Total Ingresos',
              totalIngresos,
              Colors.green,
              Icons.trending_up,
            ),
            const SizedBox(height: 15),
            // Tarjeta de Total Gastos
            _buildResumenCard(
              'Total Gastos',
              totalGastos,
              Colors.red,
              Icons.trending_down,
            ),
            const SizedBox(height: 15),
            // Tarjeta de Balance
            _buildResumenCard(
              'Balance',
              balance,
              balance >= 0 ? Colors.blue : Colors.orange,
              Icons.account_balance,
            ),
            const SizedBox(height: 30),
            // Mensaje informativo
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    balance >= 0 ? Icons.check_circle : Icons.warning,
                    color: balance >= 0 ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      balance >= 0
                          ? '¡Bien hecho! Tus ingresos superan tus gastos'
                          : 'Cuidado: Estás gastando más de lo que ingresas',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget para crear las tarjetas de resumen
  Widget _buildResumenCard(
    String titulo,
    double monto,
    Color color,
    IconData icono,
  ) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Icono y título
            Row(
              children: [
                Icon(icono, size: 40, color: color),
                const SizedBox(width: 15),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            // Monto
            Text(
              '\$${monto.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
