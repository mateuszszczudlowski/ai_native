import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('pl'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In pl, this message translates to:
  /// **'AI Product Manager'**
  String get appTitle;

  /// No description provided for @navProducts.
  ///
  /// In pl, this message translates to:
  /// **'Produkty'**
  String get navProducts;

  /// No description provided for @navOrder.
  ///
  /// In pl, this message translates to:
  /// **'Zamówienie'**
  String get navOrder;

  /// No description provided for @productsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Produkty'**
  String get productsTitle;

  /// No description provided for @refreshInstruction.
  ///
  /// In pl, this message translates to:
  /// **'Naciśnij przycisk odświeżania aby załadować produkty'**
  String get refreshInstruction;

  /// No description provided for @errorTitle.
  ///
  /// In pl, this message translates to:
  /// **'Błąd'**
  String get errorTitle;

  /// No description provided for @tryAgain.
  ///
  /// In pl, this message translates to:
  /// **'Spróbuj ponownie'**
  String get tryAgain;

  /// No description provided for @emptyProductsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brak produktów'**
  String get emptyProductsTitle;

  /// No description provided for @emptyProductsMessage.
  ///
  /// In pl, this message translates to:
  /// **'Brak wyników w tej kategorii lub zapytaniu'**
  String get emptyProductsMessage;

  /// No description provided for @searchFound.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one {Znaleziono 1 produkt dla \"{query}\"} other {Znaleziono {count} produktów dla \"{query}\"}}'**
  String searchFound(num count, Object query);

  /// No description provided for @clear.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść'**
  String get clear;

  /// No description provided for @aiTitle.
  ///
  /// In pl, this message translates to:
  /// **'Analiza AI'**
  String get aiTitle;

  /// No description provided for @aiPrompt.
  ///
  /// In pl, this message translates to:
  /// **'Opisz czego potrzebujesz, a AI dopasuje odpowiednie produkty:'**
  String get aiPrompt;

  /// No description provided for @aiHint.
  ///
  /// In pl, this message translates to:
  /// **'Np. \"Potrzebuję 2 telefony i słuchawki do gier\"'**
  String get aiHint;

  /// No description provided for @aiAnalyze.
  ///
  /// In pl, this message translates to:
  /// **'Analizuj'**
  String get aiAnalyze;

  /// No description provided for @aiAnalyzing.
  ///
  /// In pl, this message translates to:
  /// **'Analizuję...'**
  String get aiAnalyzing;

  /// No description provided for @orderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zamówienie'**
  String get orderTitle;

  /// No description provided for @emptyOrderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brak zamówienia'**
  String get emptyOrderTitle;

  /// No description provided for @emptyOrderMessage.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj produkty z listy produktów'**
  String get emptyOrderMessage;

  /// No description provided for @orderConfirmedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zamówienie potwierdzone!'**
  String get orderConfirmedTitle;

  /// No description provided for @newOrder.
  ///
  /// In pl, this message translates to:
  /// **'Nowe zamówienie'**
  String get newOrder;

  /// No description provided for @productsCount.
  ///
  /// In pl, this message translates to:
  /// **'Produkty: {count}'**
  String productsCount(Object count);

  /// No description provided for @totalLabel.
  ///
  /// In pl, this message translates to:
  /// **'Suma:'**
  String get totalLabel;

  /// No description provided for @confirm.
  ///
  /// In pl, this message translates to:
  /// **'Potwierdź'**
  String get confirm;

  /// No description provided for @clearOrderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść zamówienie'**
  String get clearOrderTitle;

  /// No description provided for @clearOrderMessage.
  ///
  /// In pl, this message translates to:
  /// **'Czy na pewno chcesz wyczyścić całe zamówienie?'**
  String get clearOrderMessage;

  /// No description provided for @cancel.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj'**
  String get cancel;

  /// No description provided for @clearOrderAction.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść'**
  String get clearOrderAction;

  /// No description provided for @aiSuggested.
  ///
  /// In pl, this message translates to:
  /// **'Sugerowane przez AI'**
  String get aiSuggested;

  /// No description provided for @add.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj'**
  String get add;

  /// No description provided for @envBannerClose.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get envBannerClose;

  /// No description provided for @envErrorFileNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Plik \'.env\' nie został znaleziony. Sprawdź ścieżkę lub utwórz plik na podstawie .env.example.'**
  String get envErrorFileNotFound;

  /// No description provided for @envErrorWebAssetNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Dla web: zasób \'.env\' nie jest dostępny (404). Użyj lokalnego .env lub wskaż poprawną ścieżkę przez --dart-define=ENV_FILE.'**
  String get envErrorWebAssetNotFound;

  /// No description provided for @envErrorNotInitialized.
  ///
  /// In pl, this message translates to:
  /// **'Zmienne środowiskowe nie zostały zainicjalizowane. Ładowanie .env nie powiodło się.'**
  String get envErrorNotInitialized;

  /// No description provided for @envErrorFormatException.
  ///
  /// In pl, this message translates to:
  /// **'Błąd formatu pliku .env. Sprawdź składnię linijek KEY=VALUE.'**
  String get envErrorFormatException;

  /// No description provided for @envErrorGeneric.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się załadować pliku .env. Szczegóły: {details}'**
  String envErrorGeneric(Object details);

  /// No description provided for @aiUnavailableTitle.
  ///
  /// In pl, this message translates to:
  /// **'Analiza AI niedostępna'**
  String get aiUnavailableTitle;

  /// No description provided for @aiUnavailableReasonEnvNotLoaded.
  ///
  /// In pl, this message translates to:
  /// **'Plik .env nie został załadowany.'**
  String get aiUnavailableReasonEnvNotLoaded;

  /// No description provided for @aiUnavailableReasonNoKey.
  ///
  /// In pl, this message translates to:
  /// **'Brak klucza GEMINI_API_KEY w pliku .env.'**
  String get aiUnavailableReasonNoKey;

  /// No description provided for @aiUnavailableReasonInvalidKey.
  ///
  /// In pl, this message translates to:
  /// **'Klucz GEMINI_API_KEY jest nieprawidłowy lub brak uprawnień.'**
  String get aiUnavailableReasonInvalidKey;

  /// No description provided for @aiUnavailableReasonGeneric.
  ///
  /// In pl, this message translates to:
  /// **'Analiza AI niedostępna.'**
  String get aiUnavailableReasonGeneric;

  /// No description provided for @aiNoMatchesTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brak dopasowań'**
  String get aiNoMatchesTitle;

  /// No description provided for @aiNoMatchesMessage.
  ///
  /// In pl, this message translates to:
  /// **'AI nie znalazło produktów pasujących do Twojego opisu. Spróbuj użyć innych słów kluczowych lub sprawdź dostępne produkty.'**
  String get aiNoMatchesMessage;

  /// No description provided for @seeAll.
  ///
  /// In pl, this message translates to:
  /// **'Zobacz wszystkie'**
  String get seeAll;

  /// No description provided for @analysisMatchedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dopasowane produkty:'**
  String get analysisMatchedTitle;

  /// No description provided for @analysisNotFoundTitle.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono:'**
  String get analysisNotFoundTitle;

  /// No description provided for @analysisNotFoundItem.
  ///
  /// In pl, this message translates to:
  /// **'{name} (nie znaleziono)'**
  String analysisNotFoundItem(Object name);

  /// No description provided for @addAllToOrder.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj wszystkie do zamówienia'**
  String get addAllToOrder;

  /// No description provided for @productsNotLoaded.
  ///
  /// In pl, this message translates to:
  /// **'Produkty nie są załadowane'**
  String get productsNotLoaded;

  /// No description provided for @searchProductsHint.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj produktów...'**
  String get searchProductsHint;

  /// No description provided for @productAddedToOrder.
  ///
  /// In pl, this message translates to:
  /// **'{title} dodano do zamówienia'**
  String productAddedToOrder(Object title);

  /// No description provided for @addedProductsToOrder.
  ///
  /// In pl, this message translates to:
  /// **'Dodano {count} produktów do zamówienia'**
  String addedProductsToOrder(Object count);

  /// No description provided for @noInternetMessage.
  ///
  /// In pl, this message translates to:
  /// **'Brak internetu — sprawdź połączenie'**
  String get noInternetMessage;

  /// No description provided for @loadProductsError.
  ///
  /// In pl, this message translates to:
  /// **'Błąd podczas ładowania produktów: {details}'**
  String loadProductsError(Object details);

  /// No description provided for @searchError.
  ///
  /// In pl, this message translates to:
  /// **'Błąd podczas wyszukiwania: {details}'**
  String searchError(Object details);

  /// No description provided for @orderProcessError.
  ///
  /// In pl, this message translates to:
  /// **'Błąd podczas przetwarzania zamówienia: {details}'**
  String orderProcessError(Object details);

  /// No description provided for @exportJson.
  ///
  /// In pl, this message translates to:
  /// **'Eksportuj JSON'**
  String get exportJson;

  /// No description provided for @exportJsonCopied.
  ///
  /// In pl, this message translates to:
  /// **'JSON zamówienia skopiowano do schowka'**
  String get exportJsonCopied;

  /// No description provided for @exportEmptyOrder.
  ///
  /// In pl, this message translates to:
  /// **'Nie można eksportować pustego zamówienia'**
  String get exportEmptyOrder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
