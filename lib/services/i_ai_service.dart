import '../models/order.dart';
import '../models/product.dart';

abstract class IAIService {
  Future<AIAnalysisResult> analyzeOrderText(String orderText, List<Product> availableProducts);
  Future<String> analyzeOrderQuality(AIAnalysisResult result, String originalText);
  Future<List<String>> generateSuggestions(String partialText, List<Product> availableProducts);
}