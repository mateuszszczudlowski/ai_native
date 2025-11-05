# AI Product Manager

Aplikacja Flutter do zarządzania produktami z wykorzystaniem sztucznej inteligencji Google Gemini. Aplikacja pozwala na przeglądanie produktów z API oraz tworzenie zamówień za pomocą naturalnego języka.

## Funkcjonalności

### 🛍️ Zarządzanie Produktami
- Przeglądanie produktów z API DummyJSON
- Wyszukiwanie produktów
- Filtrowanie według kategorii
- Dodawanie produktów do zamówienia

### 🤖 AI-Powered Zamówienia
- Analiza tekstu zamówienia przez Google Gemini AI
- Automatyczne dopasowywanie produktów do opisu
- Sugestie produktów na podstawie kontekstu
- Inteligentne zarządzanie ilościami

### 📱 Interfejs Użytkownika
- Nowoczesny Material Design 3
- Responsywny layout
- Intuicyjna nawigacja
- Obsługa trybu ciemnego

## Architektura

Aplikacja wykorzystuje **Clean Architecture** z wzorcem **BLoC** (Business Logic Component):

```
lib/
├── blocs/           # Logika biznesowa (BLoC)
│   ├── product/     # Zarządzanie produktami
│   └── order/       # Zarządzanie zamówieniami
├── models/          # Modele danych
├── services/        # Serwisy (API, AI)
├── screens/         # Ekrany aplikacji
├── widgets/         # Komponenty UI
└── utils/           # Narzędzia pomocnicze
```

## Wymagania

- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Klucz API Google Gemini

## Instalacja

### 1. Klonowanie repozytorium
```bash
git clone <repository-url>
cd ai_native
```

### 2. Instalacja zależności
```bash
flutter pub get
```

### 3. Konfiguracja zmiennych środowiskowych

W repozytorium znajduje się plik `.env.example` z przykładową konfiguracją. Masz dwie opcje konfiguracji:

1) Lokalnie w katalogu projektu (ignorowane przez Git):

```bash
cp .env.example .env
```

2) Poza repozytorium (np. w katalogu domowym) i wskazanie ścieżki przy uruchomieniu:

```bash
cp .env.example ~/secrets/ai_native/.env
flutter run --dart-define=ENV_FILE=/absolute/path/to/.env
```

Przykładowa zawartość:

```env
GEMINI_API_KEY=your_gemini_api_key_here
APP_NAME=AI Product Manager
APP_VERSION=1.0.0
```

Uwagi:
- Plik `.env` w katalogu projektu jest ignorowany przez `.gitignore` i nie będzie wersjonowany.
- Jeśli nie podasz `ENV_FILE`, aplikacja spróbuje załadować `.env` z katalogu projektu.

**Jak uzyskać klucz API Gemini:**
1. Przejdź do [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Zaloguj się na swoje konto Google
3. Utwórz nowy klucz API
4. Skopiuj klucz i wklej do pliku `.env`

### 4. Uruchomienie aplikacji
```bash
flutter run
```

## Użytkowanie

### Przeglądanie Produktów
1. Otwórz zakładkę "Produkty"
2. Przeglądaj dostępne produkty
3. Użyj wyszukiwarki lub filtrów kategorii
4. Dodawaj produkty do zamówienia przyciskiem "+"

### Tworzenie Zamówienia z AI
1. Przejdź do zakładki "Zamówienie"
2. Opisz swoje zamówienie w naturalnym języku, np.:
   - "Chcę kupić 2 telefony iPhone i słuchawki bezprzewodowe"
   - "Potrzebuję laptopa do pracy i mysz"
   - "Szukam sukienki na imprezę i butów na obcasie"
3. Naciśnij "Analizuj AI"
4. Przejrzyj sugerowane produkty
5. Dodaj wybrane produkty do zamówienia
6. Potwierdź zamówienie

### Zarządzanie Zamówieniem
- Zmieniaj ilości produktów
- Usuwaj niepotrzebne pozycje
- Sprawdzaj sumę zamówienia
- Czyść całe zamówienie

## Zależności

### Główne pakiety
- `flutter_bloc: ^8.1.3` - Zarządzanie stanem
- `equatable: ^2.0.5` - Porównywanie obiektów
- `http: ^1.1.0` - Komunikacja HTTP
- `google_generative_ai: ^0.2.2` - Integracja z Gemini AI
- `flutter_dotenv: ^5.1.0` - Zmienne środowiskowe

### API
- **DummyJSON API**: Źródło danych produktów
- **Google Gemini AI**: Analiza tekstu i sugestie

## Struktura Danych

### Product Model
```dart
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String? image;
  final String? category;
}
```

### Order Model
```dart
class OrderItem {
  final Product product;
  final int quantity;
  double get totalPrice => product.price * quantity;
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime createdAt;
}
```

## Rozwiązywanie Problemów

### Błędy API
- Sprawdź połączenie internetowe
- Upewnij się, że klucz Gemini API jest prawidłowy
- Sprawdź logi w konsoli Flutter

### Problemy z budowaniem
```bash
# Wyczyść cache
flutter clean
flutter pub get

# Sprawdź wersję Flutter
flutter doctor
```

### Błędy AI
- Sprawdź klucz API w pliku `.env`
- Upewnij się, że masz aktywne konto Google AI
- Sprawdź limity API w Google Cloud Console

## Rozwój

### Dodawanie nowych funkcji
1. Utwórz odpowiednie eventy i stany w BLoC
2. Zaimplementuj logikę w BLoC
3. Zaktualizuj UI w odpowiednich ekranach
4. Dodaj testy jednostkowe

### Testowanie
```bash
# Uruchom testy
flutter test

# Analiza kodu
flutter analyze
```

## Licencja

Ten projekt jest dostępny na licencji MIT.

## Wsparcie

W przypadku problemów lub pytań, utwórz issue w repozytorium GitHub.

---

**Uwaga**: Pamiętaj o zabezpieczeniu klucza API Gemini i nie udostępniaj go publicznie!

## Struktura widgetów i importy

Refaktor podzielił duże pliki widgetów na mniejsze, wyspecjalizowane komponenty oraz dodał tzw. „barrel exports”, aby zachować dotychczasowe ścieżki importów.

### Order (zamówienie)
- Katalog: `lib/widgets/order/`
- Kluczowe komponenty: `order_empty_state.dart`, `order_items_list.dart`, `order_error_state.dart`, `order_confirmed_state.dart`, `order_summary_bar.dart`
- Barrel: `lib/widgets/order_widgets.dart`

Przykład importu (zalecany – przez barrel):
```dart
import 'package:ai_native/widgets/order_widgets.dart';

// Dostępne klasy: OrderEmptyState, OrderItemsList, OrderErrorState,
// OrderConfirmedState, OrderSummaryBar
```

Możesz też importować konkretny komponent bezpośrednio:
```dart
import 'package:ai_native/widgets/order/order_summary_bar.dart';
```

### Products (produkty)
- Katalog: `lib/widgets/products/`
- Kluczowe komponenty: `search_results_info.dart`, `product_search_field.dart`, `ai_unavailable_message.dart`, `no_results_message.dart`, `analysis_result_item.dart`, `analysis_results.dart`, `product_grid.dart`, `ai_analysis_section.dart`
- Barrel: `lib/widgets/products_widgets.dart`

Przykład importu (zalecany – przez barrel):
```dart
import 'package:ai_native/widgets/products_widgets.dart';

// Dostępne klasy m.in.: ProductSearchField, SearchResultsInfo, ProductGrid,
// AIAnalysisSection, NoResultsMessage, AnalysisResults, AnalysisResultItem
```

Możesz ograniczyć eksportowane symbole:
```dart
import 'package:ai_native/widgets/products_widgets.dart' show ProductGrid, AIAnalysisSection;
```

### Wskazówki dotyczące importów
- Preferuj import przez „barrel”, aby uprościć ścieżki i utrzymać spójność.
- W przypadku użycia jednego, specyficznego komponentu możesz importować bezpośrednio z podkatalogu.
- Istniejące importy do `order_widgets.dart` i `products_widgets.dart` nadal działają – pliki pełnią rolę barrel eksportów.

### Motywacja refaktoru
- Lepsza czytelność i separacja odpowiedzialności.
- Łatwiejsze testowanie i ponowne użycie komponentów.
- Mniej konfliktów przy rozwoju wielu funkcji równolegle.
