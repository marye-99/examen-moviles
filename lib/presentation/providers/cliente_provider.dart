import 'package:flutter/foundation.dart';
import '../../domain/entities/cliente.dart';
import '../../domain/usecases/get_all_clientes_usecase.dart';
import '../../domain/usecases/create_cliente_usecase.dart';

class ClienteProvider extends ChangeNotifier {
  final GetAllClientesUseCase _getAllClientesUseCase;
  final CreateClienteUseCase _createClienteUseCase;

  ClienteProvider(this._getAllClientesUseCase, this._createClienteUseCase);

  List<Cliente> _clientes = [];
  bool _isLoading = false;
  String? _error;

  List<Cliente> get clientes => _clientes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadClientes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _clientes = await _getAllClientesUseCase();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _clientes = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createCliente(Cliente cliente) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newCliente = await _createClienteUseCase(cliente);
      _clientes.add(newCliente);
      _error = null;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
