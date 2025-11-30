import '../repositories/pedido_repository.dart';

class DeletePedidoUseCase {
  final PedidoRepository repository;

  DeletePedidoUseCase(this.repository);

  Future<void> call(int id) {
    return repository.delete(id);
  }
}
