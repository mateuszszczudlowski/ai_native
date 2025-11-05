import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../services/i_ai_service.dart';
import '../services/ai_service_adapter.dart';
import '../models/product.dart';
import '../models/order.dart';

abstract class IAIRepository {
  Future<AIAnalysisResult> analyzeOrderText(
    String orderText,
    List<Product> availableProducts,
  );

  Future<String> analyzeOrderQuality(
    AIAnalysisResult analysisResult,
    String originalText,
  );

  Future<List<String>> generateSuggestions(
    String partialText,
    List<Product> availableProducts,
  );
}

class AIRepository implements IAIRepository {
  final IAIService _service;

  AIRepository({IAIService? service}) : _service = service ?? _ensureService();

  static IAIService _ensureService() {
    if (!dotenv.isInitialized) {
      throw Exception('Plik .env nie został załadowany.');
    }
    final key = dotenv.env['GEMINI_API_KEY'] ?? '';
    if (key.isEmpty) {
      throw Exception('Brak klucza GEMINI_API_KEY w pliku .env.');
    }
    return const AIServiceAdapter();
  }

  @override
  Future<AIAnalysisResult> analyzeOrderText(
    String orderText,
    List<Product> availableProducts,
  ) {
    return _service.analyzeOrderText(orderText, availableProducts);
  }

  @override
  Future<String> analyzeOrderQuality(
    AIAnalysisResult analysisResult,
    String originalText,
  ) {
    return _service.analyzeOrderQuality(analysisResult, originalText);
  }

  @override
  Future<List<String>> generateSuggestions(
    String partialText,
    List<Product> availableProducts,
  ) {
    return _service.generateSuggestions(partialText, availableProducts);
  }
}