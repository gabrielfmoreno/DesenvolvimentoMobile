import 'dart:convert';
import '../models/produto.dart';
import '../services/api_service.dart';

class ProdutoRepository {
  final ApiService _api = ApiService();

  Future<List<Produto>> getProdutos() async {
    final response = await _api.get('/produtos');
    if (response.statusCode == 200) {
      final List<dynamic> list = jsonDecode(response.body);
      return list.map((item) => Produto.fromJson(item)).toList();
    } else {
      throw Exception('Erro ao carregar produtos: ${response.statusCode}');
    }
  }

  Future<Produto> createProduto(Produto produto) async {
    final response = await _api.post('/produtos', produto.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Produto.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao criar produto');
    }
  }

  Future<Produto> updateProduto(Produto produto) async {
    final response = await _api.put('/produtos/${produto.id}', produto.toJson());
    if (response.statusCode == 200) {
      return Produto.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao atualizar produto');
    }
  }

  Future<void> deleteProduto(int id) async {
    final response = await _api.delete('/produtos/$id');
    if (response.statusCode != 204) {
      throw Exception('Erro ao deletar produto');
    }
  }
}
