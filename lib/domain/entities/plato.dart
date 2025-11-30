class Plato {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;

  const Plato({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
  });

  factory Plato.fromJson(Map<String, dynamic> json) {
    return Plato(
      id: json['id'] as int?,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      precio: (json['precio'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Plato &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

