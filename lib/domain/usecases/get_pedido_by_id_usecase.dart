import '../entities/pedido.dart';
import '../repositories/pedido_repository.dart';

class GetPedidoByIdUseCase {
  final PedidoRepository repository;

  GetPedidoByIdUseCase(this.repository);

  Future<Pedido> call(int id) {
    return repository.getById(id);
  }
}
