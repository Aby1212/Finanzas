class Movimiento {
  // Propiedades de cada movimiento
  String descripcion; // Descripción del movimiento (ej: "Compra de comida")
  double monto; // Cantidad de dinero
  String tipo; // Tipo: "Ingreso" o "Gasto"
  DateTime fecha; // Fecha del movimiento

  // Constructor: crea un nuevo movimiento
  Movimiento({
    required this.descripcion,
    required this.monto,
    required this.tipo,
    required this.fecha,
  });

  // Método para convertir el movimiento a texto
  @override
  String toString() {
    return '$descripcion - \$${monto.toStringAsFixed(2)} ($tipo)';
  }
}
