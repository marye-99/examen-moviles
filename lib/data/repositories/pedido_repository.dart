import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/repositories/pedido_repository.dart' as domain;

class PedidoRepositoryImpl implements domain.PedidoRepository {
  final http.Client _client;

  PedidoRepositoryImpl({http.Client? client}) 
      : _client = client ?? http.Client();

  @override
  Future<List<Pedido>> getAll() async {
    try {
      final response = await _client.get(
        Uri.parse(ApiConfig.pedidosUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(utf8.decode(response.bodyBytes));
        return jsonList.map((json) => Pedido.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar pedidos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Pedido> getById(int id) async {
    try {
      final response = await _client.get(
        Uri.parse('${ApiConfig.pedidosUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return Pedido.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else if (response.statusCode == 404) {
        throw Exception('Pedido no encontrado');
      } else {
        throw Exception('Error al cargar pedido: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Pedido> create(Pedido pedido) async {
    try {
      final response = await _client.post(
        Uri.parse(ApiConfig.pedidosUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(pedido.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Pedido.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else {
        throw Exception('Error al crear pedido: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<Pedido> update(int id, Pedido pedido) async {
    try {
      final response = await _client.put(
        Uri.parse('${ApiConfig.pedidosUrl}/$id'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(pedido.toJson()),
      );

      if (response.statusCode == 200) {
        return Pedido.fromJson(json.decode(utf8.decode(response.bodyBytes)));
      } else if (response.statusCode == 404) {
        throw Exception('Pedido no encontrado');
      } else {
        throw Exception('Error al actualizar pedido: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  @override
  Future<void> delete(int id) async {
    try {
      final response = await _client.delete(
        Uri.parse('${ApiConfig.pedidosUrl}/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 204 && response.statusCode != 200) {
        if (response.statusCode == 404) {
          throw Exception('Pedido no encontrado');
        } else {
          throw Exception('Error al eliminar pedido: ${response.statusCode}');
        }
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
