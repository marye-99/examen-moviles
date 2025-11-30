import '../../domain/entities/pedido.dart';
import '../../domain/entities/cliente.dart';
import '../../domain/entities/plato.dart';

class PedidoModel extends Pedido {
  PedidoModel({
    required int? id,
    required int numeroMesa,
    required Cliente cliente,
    required Plato plato,
  }) : super(
    id: id,
    numeroMesa: numeroMesa,
    cliente: cliente,
    plato: plato,
  );

  factory PedidoModel.fromJson(Map<String, dynamic> json) {
    return PedidoModel(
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
