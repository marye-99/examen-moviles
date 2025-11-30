import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../../domain/entities/cliente.dart';
import '../../domain/repositories/cliente_repository.dart' as domain;

class ClienteRepositoryImpl implements domain.ClienteRepository {
  final http.Client _client;

  ClienteRepositoryImpl({http.Client? client}) 
      : _client = client ?? http.Client();

  @override
  Future<List<Cliente>> getAll() async {
    try {
      final response = await _client.get(
        Uri.parse(ApiConfig.clientesUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
        return jsonList.map((json) => Cliente.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar clientes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Cliente> getById(int id) async {
    try {
      final response = await _client.get(
        Uri.parse('${ApiConfig.clientesUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return Cliente.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al cargar cliente: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Cliente> create(Cliente cliente) async {
    try {
      final response = await _client.post(
        Uri.parse(ApiConfig.clientesUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cliente.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Cliente.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al crear cliente: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Cliente> update(int id, Cliente cliente) async {
    try {
      final response = await _client.put(
        Uri.parse('${ApiConfig.clientesUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cliente.toJson()),
      );

      if (response.statusCode == 200) {
        return Cliente.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al actualizar cliente: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<void> delete(int id) async {
    try {
      final response = await _client.delete(
        Uri.parse('${ApiConfig.clientesUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 204 && response.statusCode != 200) {
        throw Exception('Error al eliminar cliente: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
