import '../entities/plato.dart';

abstract class PlatoRepository {
  Future<List<Plato>> getAll();
  Future<Plato> getById(int id);
  Future<Plato> create(Plato plato);
  Future<Plato> update(int id, Plato plato);
  Future<void> delete(int id);
}
