import '../entities/pedido.dart';

abstract class PedidoRepository {
  Future<List<Pedido>> getAll();
  Future<Pedido> getById(int id);
  Future<Pedido> create(Pedido pedido);
  Future<Pedido> update(int id, Pedido pedido);
  Future<void> delete(int id);
}
