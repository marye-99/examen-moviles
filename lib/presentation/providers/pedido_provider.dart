import 'package:flutter/foundation.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/usecases/get_all_pedidos_usecase.dart';
import '../../domain/usecases/create_pedido_usecase.dart';
import '../../domain/usecases/update_pedido_usecase.dart';
import '../../domain/usecases/delete_pedido_usecase.dart';

class PedidoProvider extends ChangeNotifier {
  final GetAllPedidosUseCase _getAllPedidosUseCase;
  final CreatePedidoUseCase _createPedidoUseCase;
  final UpdatePedidoUseCase _updatePedidoUseCase;
  final DeletePedidoUseCase _deletePedidoUseCase;

  PedidoProvider(
    this._getAllPedidosUseCase,
    this._createPedidoUseCase,
    this._updatePedidoUseCase,
    this._deletePedidoUseCase,
  );

  List<Pedido> _pedidos = [];
  bool _isLoading = false;
  String? _error;

  List<Pedido> get pedidos => _pedidos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPedidos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _pedidos = await _getAllPedidosUseCase();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _pedidos = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createPedido(Pedido pedido) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newPedido = await _createPedidoUseCase(pedido);
      _pedidos.insert(0, newPedido);
      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePedido(int id, Pedido pedido) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final updatedPedido = await _updatePedidoUseCase(id, pedido);
      final index = _pedidos.indexWhere((p) => p.id == id);
      if (index != -1) {
        _pedidos[index] = updatedPedido;
      }
      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePedido(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _deletePedidoUseCase(id);
      _pedidos.removeWhere((p) => p.id == id);
      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
