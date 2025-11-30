import 'package:flutter/foundation.dart';
import '../../domain/entities/plato.dart';
import '../../domain/usecases/get_all_platos_usecase.dart';
import '../../domain/usecases/create_plato_usecase.dart';

class PlatoProvider extends ChangeNotifier {
  final GetAllPlatosUseCase _getAllPlatosUseCase;
  final CreatePlatoUseCase _createPlatoUseCase;

  PlatoProvider(this._getAllPlatosUseCase, this._createPlatoUseCase);

  List<Plato> _platos = [];
  bool _isLoading = false;
  String? _error;

  List<Plato> get platos => _platos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadPlatos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _platos = await _getAllPlatosUseCase();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _platos = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Plato?> createPlato(Plato plato) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newPlato = await _createPlatoUseCase(plato);
      _platos.add(newPlato);
      _error = null;
      return newPlato;
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
