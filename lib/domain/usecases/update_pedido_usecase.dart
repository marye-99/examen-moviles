import '../entities/pedido.dart';
import '../repositories/pedido_repository.dart';

class UpdatePedidoUseCase {
  final PedidoRepository repository;

  UpdatePedidoUseCase(this.repository);

  Future<Pedido> call(int id, Pedido pedido) {
    return repository.update(id, pedido);
  }
}
