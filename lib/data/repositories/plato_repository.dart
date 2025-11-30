import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../../domain/entities/plato.dart';
import '../../domain/repositories/plato_repository.dart' as domain;

class PlatoRepositoryImpl implements domain.PlatoRepository {
  final http.Client _client;

  PlatoRepositoryImpl({http.Client? client}) 
      : _client = client ?? http.Client();

  @override
  Future<List<Plato>> getAll() async {
    try {
      final response = await _client.get(
        Uri.parse(ApiConfig.platosUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
        return jsonList.map((json) => Plato.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar platos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Plato> getById(int id) async {
    try {
      final response = await _client.get(
        Uri.parse('${ApiConfig.platosUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return Plato.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al cargar plato: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Plato> create(Plato plato) async {
    try {
      final response = await _client.post(
        Uri.parse(ApiConfig.platosUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(plato.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Plato.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al crear plato: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Plato> update(int id, Plato plato) async {
    try {
      final response = await _client.put(
        Uri.parse('${ApiConfig.platosUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(plato.toJson()),
      );

      if (response.statusCode == 200) {
        return Plato.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al actualizar plato: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<void> delete(int id) async {
    try {
      final response = await _client.delete(
        Uri.parse('${ApiConfig.platosUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 204 && response.statusCode != 200) {
        throw Exception('Error al eliminar plato: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
