import '../entities/cliente.dart';
import '../repositories/cliente_repository.dart';

class CreateClienteUseCase {
  final ClienteRepository repository;

  CreateClienteUseCase(this.repository);

  Future<Cliente> call(Cliente cliente) {
    return repository.create(cliente);
  }
}
