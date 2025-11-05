import '../models/product.dart';
import '../services/i_api_service.dart';
import '../services/api_service_adapter.dart';

abstract class IProductRepository {
  Future<List<Product>> getProducts({int limit = 50});
  Future<List<Product>> searchProducts(String query);
  Future<Product> getProduct(int id);
}

class ProductRepository implements IProductRepository {
  final IApiService _api;
  const ProductRepository({IApiService? api}) : _api = api ?? const ApiServiceAdapter();

  @override
  Future<List<Product>> getProducts({int limit = 50}) {
    return _api.getProducts(limit: limit);
  }

  @override
  Future<List<Product>> searchProducts(String query) {
    return _api.searchProducts(query);
  }

  @override
  Future<Product> getProduct(int id) {
    return _api.getProduct(id);
  }
}