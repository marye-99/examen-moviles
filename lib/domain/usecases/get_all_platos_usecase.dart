import '../entities/plato.dart';
import '../repositories/plato_repository.dart';

class GetAllPlatosUseCase {
  final PlatoRepository repository;

  GetAllPlatosUseCase(this.repository);

  Future<List<Plato>> call() {
    return repository.getAll();
  }
}
