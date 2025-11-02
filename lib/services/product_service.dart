// lib/services/product_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String _baseUrl = 'https://fakestoreapi.com';
  final _headers = {'Content-Type': 'application/json'};

  Future<List<Product>> fetchProducts() async {
    final uri = Uri.parse('$_baseUrl/products');
    final resp = await http.get(uri).timeout(const Duration(seconds: 15));

    if (resp.statusCode == 200) {
      final List data = json.decode(resp.body) as List;
      return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
    }
    if (resp.statusCode == 400) {
      throw Exception('Bad request ao listar produtos.');
    }
    throw Exception('Falha ao carregar produtos (HTTP ${resp.statusCode}).');
  }

  Future<Product> fetchProductById(int id) async {
    final uri = Uri.parse('$_baseUrl/products/$id');
    final resp = await http.get(uri).timeout(const Duration(seconds: 15));

    if (resp.statusCode == 200) {
      return Product.fromJson(json.decode(resp.body) as Map<String, dynamic>);
    }
    if (resp.statusCode == 400) {
      throw Exception('Bad request ao buscar o produto #$id.');
    }
    throw Exception('Falha ao carregar produto (HTTP ${resp.statusCode}).');
  }

  Future<Product> createProduct(Product p) async {
    final uri = Uri.parse('$_baseUrl/products');
    final body = json.encode({
      'id': p.id,
      'title': p.title,
      'price': p.price,
      'description': p.description,
      'category': p.category,
      'image': p.image,
    });

    final resp = await http
        .post(uri, headers: _headers, body: body)
        .timeout(const Duration(seconds: 15));

    if (resp.statusCode == 201) {
      return Product.fromJson(json.decode(resp.body) as Map<String, dynamic>);
    }
    if (resp.statusCode == 400) {
      throw Exception('Bad request ao criar produto.');
    }
    throw Exception('Falha ao criar produto (HTTP ${resp.statusCode}).');
  }

  Future<Product> updateProduct(Product p) async {
    final uri = Uri.parse('$_baseUrl/products/${p.id}');
    final body = json.encode({
      'id': p.id,
      'title': p.title,
      'price': p.price,
      'description': p.description,
      'category': p.category,
      'image': p.image,
    });

    final resp = await http
        .put(uri, headers: _headers, body: body)
        .timeout(const Duration(seconds: 15));

    if (resp.statusCode == 200) {
      return Product.fromJson(json.decode(resp.body) as Map<String, dynamic>);
    }
    if (resp.statusCode == 400) {
      throw Exception('Bad request ao atualizar produto #${p.id}.');
    }
    throw Exception('Falha ao atualizar produto (HTTP ${resp.statusCode}).');
  }

  Future<void> deleteProduct(int id) async {
    final uri = Uri.parse('$_baseUrl/products/$id');
    final resp = await http
        .delete(uri, headers: _headers)
        .timeout(const Duration(seconds: 15));

    if (resp.statusCode == 200) return;
    if (resp.statusCode == 400) {
      throw Exception('Bad request ao deletar o produto #$id.');
    }
    throw Exception('Falha ao deletar produto (HTTP ${resp.statusCode}).');
  }
}
