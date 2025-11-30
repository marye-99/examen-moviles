import '../entities/cliente.dart';

abstract class ClienteRepository {
  Future<List<Cliente>> getAll();
  Future<Cliente> getById(int id);
  Future<Cliente> create(Cliente cliente);
  Future<Cliente> update(int id, Cliente cliente);
  Future<void> delete(int id);
}
