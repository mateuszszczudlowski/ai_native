// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'AI Product Manager';

  @override
  String get navProducts => 'Produkty';

  @override
  String get navOrder => 'Zamówienie';

  @override
  String get productsTitle => 'Produkty';

  @override
  String get refreshInstruction =>
      'Naciśnij przycisk odświeżania aby załadować produkty';

  @override
  String get errorTitle => 'Błąd';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get emptyProductsTitle => 'Brak produktów';

  @override
  String get emptyProductsMessage =>
      'Brak wyników w tej kategorii lub zapytaniu';

  @override
  String searchFound(num count, Object query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count produktów dla \"$query\"',
      one: 'Znaleziono 1 produkt dla \"$query\"',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Wyczyść';

  @override
  String get aiTitle => 'Analiza AI';

  @override
  String get aiPrompt =>
      'Opisz czego potrzebujesz, a AI dopasuje odpowiednie produkty:';

  @override
  String get aiHint => 'Np. \"Potrzebuję 2 telefony i słuchawki do gier\"';

  @override
  String get aiAnalyze => 'Analizuj';

  @override
  String get aiAnalyzing => 'Analizuję...';

  @override
  String get orderTitle => 'Zamówienie';

  @override
  String get emptyOrderTitle => 'Brak zamówienia';

  @override
  String get emptyOrderMessage => 'Dodaj produkty z listy produktów';

  @override
  String get orderConfirmedTitle => 'Zamówienie potwierdzone!';

  @override
  String get newOrder => 'Nowe zamówienie';

  @override
  String productsCount(Object count) {
    return 'Produkty: $count';
  }

  @override
  String get totalLabel => 'Suma:';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get clearOrderTitle => 'Wyczyść zamówienie';

  @override
  String get clearOrderMessage =>
      'Czy na pewno chcesz wyczyścić całe zamówienie?';

  @override
  String get cancel => 'Anuluj';

  @override
  String get clearOrderAction => 'Wyczyść';

  @override
  String get aiSuggested => 'Sugerowane przez AI';

  @override
  String get add => 'Dodaj';

  @override
  String get envBannerClose => 'Zamknij';

  @override
  String get envErrorFileNotFound =>
      'Plik \'.env\' nie został znaleziony. Sprawdź ścieżkę lub utwórz plik na podstawie .env.example.';

  @override
  String get envErrorWebAssetNotFound =>
      'Dla web: zasób \'.env\' nie jest dostępny (404). Użyj lokalnego .env lub wskaż poprawną ścieżkę przez --dart-define=ENV_FILE.';

  @override
  String get envErrorNotInitialized =>
      'Zmienne środowiskowe nie zostały zainicjalizowane. Ładowanie .env nie powiodło się.';

  @override
  String get envErrorFormatException =>
      'Błąd formatu pliku .env. Sprawdź składnię linijek KEY=VALUE.';

  @override
  String envErrorGeneric(Object details) {
    return 'Nie udało się załadować pliku .env. Szczegóły: $details';
  }

  @override
  String get aiUnavailableTitle => 'Analiza AI niedostępna';

  @override
  String get aiUnavailableReasonEnvNotLoaded =>
      'Plik .env nie został załadowany.';

  @override
  String get aiUnavailableReasonNoKey =>
      'Brak klucza GEMINI_API_KEY w pliku .env.';

  @override
  String get aiUnavailableReasonInvalidKey =>
      'Klucz GEMINI_API_KEY jest nieprawidłowy lub brak uprawnień.';

  @override
  String get aiUnavailableReasonGeneric => 'Analiza AI niedostępna.';

  @override
  String get aiNoMatchesTitle => 'Brak dopasowań';

  @override
  String get aiNoMatchesMessage =>
      'AI nie znalazło produktów pasujących do Twojego opisu. Spróbuj użyć innych słów kluczowych lub sprawdź dostępne produkty.';

  @override
  String get seeAll => 'Zobacz wszystkie';

  @override
  String get analysisMatchedTitle => 'Dopasowane produkty:';

  @override
  String get analysisNotFoundTitle => 'Nie znaleziono:';

  @override
  String analysisNotFoundItem(Object name) {
    return '$name (nie znaleziono)';
  }

  @override
  String get addAllToOrder => 'Dodaj wszystkie do zamówienia';

  @override
  String get productsNotLoaded => 'Produkty nie są załadowane';

  @override
  String get searchProductsHint => 'Szukaj produktów...';

  @override
  String productAddedToOrder(Object title) {
    return '$title dodano do zamówienia';
  }

  @override
  String addedProductsToOrder(Object count) {
    return 'Dodano $count produktów do zamówienia';
  }

  @override
  String get noInternetMessage => 'Brak internetu — sprawdź połączenie';

  @override
  String loadProductsError(Object details) {
    return 'Błąd podczas ładowania produktów: $details';
  }

  @override
  String searchError(Object details) {
    return 'Błąd podczas wyszukiwania: $details';
  }

  @override
  String orderProcessError(Object details) {
    return 'Błąd podczas przetwarzania zamówienia: $details';
  }

  @override
  String get exportJson => 'Eksportuj JSON';

  @override
  String get exportJsonCopied => 'JSON zamówienia skopiowano do schowka';

  @override
  String get exportEmptyOrder => 'Nie można eksportować pustego zamówienia';
}
