import '../entities/cliente.dart';
import '../repositories/cliente_repository.dart';

class GetAllClientesUseCase {
  final ClienteRepository repository;

  GetAllClientesUseCase(this.repository);

  Future<List<Cliente>> call() {
    return repository.getAll();
  }
}
