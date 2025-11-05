import 'ai_service.dart';
import 'i_ai_service.dart';
import '../models/order.dart';
import '../models/product.dart';

class AIServiceAdapter implements IAIService {
  const AIServiceAdapter();

  @override
  Future<AIAnalysisResult> analyzeOrderText(String orderText, List<Product> availableProducts) {
    return AIService.instance.analyzeOrderText(orderText, availableProducts);
  }

  @override
  Future<String> analyzeOrderQuality(AIAnalysisResult result, String originalText) {
    return AIService.instance.analyzeOrderQuality(result, originalText);
  }

  @override
  Future<List<String>> generateSuggestions(String partialText, List<Product> availableProducts) {
    return AIService.instance.generateSuggestions(partialText, availableProducts);
  }
}