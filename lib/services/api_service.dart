import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://10.0.2.2:3000"; // Android emulator localhost

  Future<http.Response> get(String path) async {
    try {
      final url = Uri.parse("$baseUrl$path");
      return await http.get(url);
    } catch (e) {
      throw Exception("Erro na requisição GET: $e");
    }
  }

  Future<http.Response> post(String path, Map<String, dynamic> data) async {
    try {
      final url = Uri.parse("$baseUrl$path");
      return await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );
    } catch (e) {
      throw Exception("Erro na requisição POST: $e");
    }
  }

  Future<http.Response> put(String path, Map<String, dynamic> data) async {
    try {
      final url = Uri.parse("$baseUrl$path");
      return await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );
    } catch (e) {
      throw Exception("Erro na requisição PUT: $e");
    }
  }

  Future<http.Response> delete(String path) async {
    try {
      final url = Uri.parse("$baseUrl$path");
      return await http.delete(url);
    } catch (e) {
      throw Exception("Erro na requisição DELETE: $e");
    }
  }
}
