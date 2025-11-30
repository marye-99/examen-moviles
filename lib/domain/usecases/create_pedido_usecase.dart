import '../entities/pedido.dart';
import '../repositories/pedido_repository.dart';

class CreatePedidoUseCase {
  final PedidoRepository repository;

  CreatePedidoUseCase(this.repository);

  Future<Pedido> call(Pedido pedido) {
    return repository.create(pedido);
  }
}
