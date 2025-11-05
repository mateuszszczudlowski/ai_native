import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/product.dart';
import '../models/order.dart';

class AIService {
  static AIService? _instance;
  late GenerativeModel _model;

  AIService._internal() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    if (apiKey.isEmpty) {
      throw Exception('GEMINI_API_KEY not found in .env file');
    }

    _model = GenerativeModel(
      model: 'gemini-2.5-pro',
      apiKey: apiKey,
      generationConfig: GenerationConfig(
        temperature: 0.7,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: 1024,
      ),
    );
  }

  static AIService get instance {
    _instance ??= AIService._internal();
    return _instance!;
  }

  Future<String> generateResponse(String prompt) async {
    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      if (response.text != null && response.text!.isNotEmpty) {
        return response.text!;
      } else {
        throw Exception('Empty response from AI');
      }
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Failed to generate AI response: $e');
    }
  }

  Future<Stream<GenerateContentResponse>> generateResponseStream(
    String prompt,
  ) async {
    try {
      final content = [Content.text(prompt)];
      return _model.generateContentStream(content);
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Failed to generate AI response stream: $e');
    }
  }

  /// Analizuje tekst zamówienia i dopasowuje produkty
  Future<AIAnalysisResult> analyzeOrderText(
    String orderText,
    List<Product> availableProducts,
  ) async {
    try {
      final prompt = _buildOrderAnalysisPrompt(orderText, availableProducts);

      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      if (response.text == null) {
        throw Exception('Brak odpowiedzi od AI');
      }

      return _parseAiResponse(response.text!, availableProducts);
    } catch (e) {
      if (e is SocketException) {
        throw Exception('Brak internetu — sprawdź połączenie');
      }
      throw Exception('Błąd analizy AI: $e');
    }
  }

  /// Generuje sugestie na podstawie częściowego tekstu
  Future<List<String>> generateSuggestions(
    String partialText,
    List<Product> availableProducts,
  ) async {
    try {
      final prompt = _buildSuggestionsPrompt(partialText, availableProducts);

      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      if (response.text == null) {
        return [];
      }

      return _parseSuggestions(response.text!);
    } catch (e) {
      if (e is SocketException) {
        return [];
      }
      return [];
    }
  }

  /// Tworzy prompt do analizy zamówienia
  String _buildOrderAnalysisPrompt(String orderText, List<Product> products) {
    final productList = products
        .map((p) => '${p.id}: ${p.title} - \$${p.price}')
        .join('\n');

    return '''
Przeanalizuj następujący tekst zamówienia i dopasuj produkty z dostępnej listy.
Zwróć wynik w formacie JSON z obiektami "found" (znalezione produkty) i "notFound" (nie znalezione produkty).

Tekst zamówienia: "$orderText"

Dostępne produkty:
$productList

Zasady:
1. Dopasuj produkty na podstawie nazwy lub opisu
2. Jeśli nie podano ilości, użyj 1
3. Jeśli produkt nie istnieje w dostępnej liście, dodaj jego nazwę do "notFound"
4. Zwróć tylko JSON bez dodatkowych komentarzy

Format odpowiedzi:
{
  "found": [
    {"productId": 1, "quantity": 2},
    {"productId": 5, "quantity": 1}
  ],
  "notFound": ["nazwa produktu", "inna nazwa"]
}
''';
  }

  /// Tworzy prompt do generowania sugestii
  String _buildSuggestionsPrompt(String partialText, List<Product> products) {
    final popularProducts = products.take(10).map((p) => p.title).toList();

    return '''
Na podstawie częściowego tekstu: "$partialText"
Zasugeruj 3-5 możliwych kontynuacji zamówienia.

Popularne produkty: ${popularProducts.join(', ')}

Zwróć sugestie w formacie:
- sugestia 1
- sugestia 2
- sugestia 3
''';
  }

  /// Parsuje odpowiedź AI do AIAnalysisResult
  AIAnalysisResult _parseAiResponse(String aiResponse, List<Product> products) {
    try {
      // Wyczyść odpowiedź z markdown i dodatkowego tekstu
      String cleanResponse = aiResponse.trim();
      if (cleanResponse.startsWith('```json')) {
        cleanResponse = cleanResponse.substring(7);
      }
      if (cleanResponse.endsWith('```')) {
        cleanResponse = cleanResponse.substring(0, cleanResponse.length - 3);
      }
      cleanResponse = cleanResponse.trim();

      final Map<String, dynamic> jsonResponse = json.decode(cleanResponse);
      final List<OrderItem> foundItems = [];
      final List<String> notFoundItems = [];

      // Parsuj znalezione produkty
      if (jsonResponse['found'] != null) {
        final List<dynamic> foundList = jsonResponse['found'];
        for (final item in foundList) {
          final productId = item['productId'] as int;
          final quantity = item['quantity'] as int;

          final product = products.firstWhere(
            (p) => p.id == productId,
            orElse: () => throw Exception('Produkt o ID $productId nie został znaleziony'),
          );

          foundItems.add(OrderItem(product: product, quantity: quantity));
        }
      }

      // Parsuj nie znalezione produkty
      if (jsonResponse['notFound'] != null) {
        final List<dynamic> notFoundList = jsonResponse['notFound'];
        notFoundItems.addAll(notFoundList.cast<String>());
      }

      return AIAnalysisResult(
        foundItems: foundItems,
        notFoundItems: notFoundItems,
      );
    } catch (e) {
      throw Exception('Błąd parsowania odpowiedzi AI: $e');
    }
  }

  /// Parsuje sugestie z odpowiedzi AI
  List<String> _parseSuggestions(String aiResponse) {
    try {
      final lines = aiResponse.split('\n');
      final suggestions = <String>[];

      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.startsWith('-') || trimmed.startsWith('•')) {
          suggestions.add(trimmed.substring(1).trim());
        }
      }

      return suggestions.take(5).toList();
    } catch (e) {
      return [];
    }
  }

  /// Analizuje jakość dopasowania produktów
  Future<String> analyzeOrderQuality(
    AIAnalysisResult analysisResult,
    String originalText,
  ) async {
    try {
      final foundDescription = analysisResult.foundItems
          .map((item) => '${item.product.title} x${item.quantity}')
          .join(', ');

      final notFoundDescription = analysisResult.notFoundItems.join(', ');

      String prompt;
      if (analysisResult.hasPartialMatch) {
        prompt = '''
Oceń jakość częściowego dopasowania produktów do tekstu zamówienia:

Oryginalny tekst: "$originalText"
Znalezione produkty: $foundDescription
Nie znalezione produkty: $notFoundDescription

Zwróć krótką ocenę (1-2 zdania) o częściowym dopasowaniu.
''';
      } else if (analysisResult.hasFullMatch) {
        prompt = '''
Oceń jakość dopasowania produktów do tekstu zamówienia:

Oryginalny tekst: "$originalText"
Dopasowane produkty: $foundDescription

Zwróć krótką ocenę (1-2 zdania) czy dopasowanie jest prawidłowe.
''';
      } else {
        prompt = '''
Oceń brak dopasowania produktów do tekstu zamówienia:

Oryginalny tekst: "$originalText"
Nie znalezione produkty: $notFoundDescription

Zwróć krótką ocenę (1-2 zdania) dlaczego nie znaleziono produktów.
''';
      }

      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      return response.text ?? 'Nie można ocenić jakości dopasowania';
    } catch (e) {
      if (e is SocketException) {
        return 'Brak internetu — sprawdź połączenie';
      }
      return 'Błąd podczas oceny: $e';
    }
  }
}
