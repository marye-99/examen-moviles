import '../entities/pedido.dart';
import '../repositories/pedido_repository.dart';

class GetAllPedidosUseCase {
  final PedidoRepository repository;

  GetAllPedidosUseCase(this.repository);

  Future<List<Pedido>> call() {
    return repository.getAll();
  }
}
