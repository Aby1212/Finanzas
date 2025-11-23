import 'package:finanzas/src/core/models/movimiento.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MovimientosPage extends StatelessWidget {
  // Lista de movimientos que se muestra
  final List<Movimiento> listaMovimientos;

  const MovimientosPage({Key? key, required this.listaMovimientos})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior
      appBar: AppBar(title: const Text('Mis Movimientos')),
      // Cuerpo de la página
      body: listaMovimientos.isEmpty
          ? _buildEmptyState() // Si no hay movimientos, mostrar mensaje
          : _buildMovimientosList(), // Si hay movimientos, mostrar lista
    );
  }

  // Widget que se muestra cuando no hay movimientos
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.inbox, size: 100, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            'No hay movimientos registrados',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          SizedBox(height: 10),
          Text(
            'Comienza agregando tu primer ingreso o gasto',
            style: TextStyle(fontSize: 14, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Widget que muestra la lista de movimientos
  Widget _buildMovimientosList() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      // Cantidad de elementos en la lista
      itemCount: listaMovimientos.length,
      // Constructor de cada elemento
      itemBuilder: (context, index) {
        // Obtener el movimiento actual
        Movimiento movimiento = listaMovimientos[index];

        // Formatear la fecha
        String fechaFormateada = DateFormat(
          'dd/MM/yyyy HH:mm',
        ).format(movimiento.fecha);

        // Determinar el color según el tipo
        Color colorTipo = movimiento.tipo == 'Ingreso'
            ? Colors.green
            : Colors.red;

        // Determinar el icono según el tipo
        IconData iconoTipo = movimiento.tipo == 'Ingreso'
            ? Icons.arrow_upward
            : Icons.arrow_downward;

        // Retornar una tarjeta con la información del movimiento
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          child: ListTile(
            // Icono al inicio
            leading: CircleAvatar(
              backgroundColor: colorTipo.withOpacity(0.2),
              child: Icon(iconoTipo, color: colorTipo),
            ),
            // Descripción del movimiento
            title: Text(
              movimiento.descripcion,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            // Fecha del movimiento
            subtitle: Text(fechaFormateada),
            // Monto del movimiento
            trailing: Text(
              '\$${movimiento.monto.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorTipo,
              ),
            ),
          ),
        );
      },
    );
  }
}
