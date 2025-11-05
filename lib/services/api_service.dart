import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';
  
  // Pobiera listę produktów z API
  static Future<List<Product>> getProducts({int limit = 50}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?limit=$limit'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> productsJson = data['products'];
        
        return productsJson
            .map((productJson) => Product.fromJson(productJson))
            .toList();
      } else {
        throw Exception('Błąd pobierania produktów: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Błąd połączenia z API: $e');
    }
  }

  // Pobiera pojedynczy produkt po ID
  static Future<Product> getProduct(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Product.fromJson(data);
      } else {
        throw Exception('Błąd pobierania produktu: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Błąd połączenia z API: $e');
    }
  }

  // Wyszukuje produkty po nazwie
  static Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/search?q=$query'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> productsJson = data['products'];
        
        return productsJson
            .map((productJson) => Product.fromJson(productJson))
            .toList();
      } else {
        throw Exception('Błąd wyszukiwania produktów: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Błąd połączenia z API: $e');
    }
  }
}