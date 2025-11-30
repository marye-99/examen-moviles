import 'cliente.dart';
import 'plato.dart';

class Pedido {
  final int? id;
  final int numeroMesa;
  final Cliente cliente;
  final Plato plato;

  Pedido({
    this.id,
    required this.numeroMesa,
    required this.cliente,
    required this.plato,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      id: json['id'] as int?,
      numeroMesa: json['numeroMesa'] as int,
      cliente: Cliente.fromJson(json['cliente'] as Map<String, dynamic>),
      plato: Plato.fromJson(json['plato'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'numeroMesa': numeroMesa,
      'cliente': cliente.toJson(),
      'plato': plato.toJson(),
    };
  }
}

