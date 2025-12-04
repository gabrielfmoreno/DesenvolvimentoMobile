import 'dart:convert';
import '../models/cliente.dart';
import '../services/api_service.dart';

class ClienteRepository {
  final ApiService _api = ApiService();

  Future<List<Cliente>> getClientes() async {
    final response = await _api.get('/clientes');
    if (response.statusCode == 200) {
      final List<dynamic> list = jsonDecode(response.body);
      return list.map((item) => Cliente.fromJson(item)).toList();
    } else {
      throw Exception('Erro ao carregar clientes: ${response.statusCode}');
    }
  }

  Future<Cliente> createCliente(Cliente cliente) async {
    final response = await _api.post('/clientes', cliente.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Cliente.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao criar cliente');
    }
  }

  Future<Cliente> updateCliente(Cliente cliente) async {
    final response = await _api.put('/clientes/${cliente.id}', cliente.toJson());
    if (response.statusCode == 200) {
      return Cliente.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao atualizar cliente');
    }
  }

  Future<void> deleteCliente(int id) async {
    final response = await _api.delete('/clientes/$id');
    if (response.statusCode != 204) {
      throw Exception('Erro ao deletar cliente');
    }
  }
}
