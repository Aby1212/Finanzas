import 'package:finanzas/src/core/models/movimiento.dart';
import 'package:flutter/material.dart';

class RegistroPage extends StatefulWidget {
  // Lista de movimientos que se comparte con otras páginas
  final List<Movimiento> listaMovimientos;

  const RegistroPage({Key? key, required this.listaMovimientos})
    : super(key: key);

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  // Controladores para los campos de texto
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController montoController = TextEditingController();

  // Variable para saber si es ingreso o gasto
  String tipoSeleccionado = 'Ingreso';

  // Función para guardar un nuevo movimiento
  void guardarMovimiento() {
    // Validar que los campos no estén vacíos
    if (descripcionController.text.isEmpty || montoController.text.isEmpty) {
      // Mostrar mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Intentar convertir el monto a número
    double? monto = double.tryParse(montoController.text);
    if (monto == null || monto <= 0) {
      // Mostrar mensaje si el monto no es válido
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa un monto válido mayor a 0'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Crear un nuevo movimiento
    Movimiento nuevoMovimiento = Movimiento(
      descripcion: descripcionController.text,
      monto: monto,
      tipo: tipoSeleccionado,
      fecha: DateTime.now(),
    );

    // Agregar el movimiento a la lista
    widget.listaMovimientos.add(nuevoMovimiento);

    // Mostrar mensaje de éxito
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Movimiento guardado exitosamente'),
        backgroundColor: Colors.green,
      ),
    );

    // Limpiar los campos
    descripcionController.clear();
    montoController.clear();

    // Regresar a la página anterior
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior
      appBar: AppBar(title: const Text('Registrar Movimiento')),
      // Cuerpo de la página
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Icono decorativo
              Icon(Icons.edit_note, size: 80, color: Colors.green.shade300),
              const SizedBox(height: 20),
              // Título
              const Text(
                'Nuevo Movimiento',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Campo de descripción
              TextField(
                controller: descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  hintText: 'Ej: Compra de supermercado',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
              ),
              const SizedBox(height: 20),
              // Campo de monto
              TextField(
                controller: montoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Monto',
                  hintText: 'Ej: 50000',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
              ),
              const SizedBox(height: 20),
              // Selector de tipo (Ingreso o Gasto)
              const Text(
                'Tipo de Movimiento:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  // Opción Ingreso
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Ingreso'),
                      value: 'Ingreso',
                      groupValue: tipoSeleccionado,
                      onChanged: (value) {
                        setState(() {
                          tipoSeleccionado = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                  ),
                  // Opción Gasto
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Gasto'),
                      value: 'Gasto',
                      groupValue: tipoSeleccionado,
                      onChanged: (value) {
                        setState(() {
                          tipoSeleccionado = value!;
                        });
                      },
                      activeColor: Colors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Botón para guardar
              ElevatedButton.icon(
                onPressed: guardarMovimiento,
                icon: const Icon(Icons.save),
                label: const Text('Guardar Movimiento'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
