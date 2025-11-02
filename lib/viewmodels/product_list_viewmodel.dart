import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/product_service.dart';

enum LoadStatus { idle, loading, success, error }

class ProductListViewModel extends ChangeNotifier {
  final ProductService _service;

  ProductListViewModel(this._service);

  LoadStatus _status = LoadStatus.idle;
  LoadStatus get status => _status;

  List<Product> _products = [];
  List<Product> get products => _products;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProducts() async {
    _status = LoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _service.fetchProducts();
      _status = LoadStatus.success;
    } catch (e) {
      _status = LoadStatus.error;
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }
}
