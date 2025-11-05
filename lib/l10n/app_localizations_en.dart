// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AI Product Manager';

  @override
  String get navProducts => 'Products';

  @override
  String get navOrder => 'Order';

  @override
  String get productsTitle => 'Products';

  @override
  String get refreshInstruction => 'Tap refresh to load products';

  @override
  String get errorTitle => 'Error';

  @override
  String get tryAgain => 'Try again';

  @override
  String get emptyProductsTitle => 'No products';

  @override
  String get emptyProductsMessage => 'No results for this category or query';

  @override
  String searchFound(num count, Object query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Found $count products for \"$query\"',
      one: 'Found 1 product for \"$query\"',
    );
    return '$_temp0';
  }

  @override
  String get clear => 'Clear';

  @override
  String get aiTitle => 'AI Analysis';

  @override
  String get aiPrompt => 'Describe what you need and AI will match products:';

  @override
  String get aiHint => 'E.g. \"I need 2 phones and gaming headphones\"';

  @override
  String get aiAnalyze => 'Analyze';

  @override
  String get aiAnalyzing => 'Analyzing...';

  @override
  String get orderTitle => 'Order';

  @override
  String get emptyOrderTitle => 'No order';

  @override
  String get emptyOrderMessage => 'Add products from the products list';

  @override
  String get orderConfirmedTitle => 'Order confirmed!';

  @override
  String get newOrder => 'New order';

  @override
  String productsCount(Object count) {
    return 'Products: $count';
  }

  @override
  String get totalLabel => 'Total:';

  @override
  String get confirm => 'Confirm';

  @override
  String get clearOrderTitle => 'Clear order';

  @override
  String get clearOrderMessage =>
      'Are you sure you want to clear the whole order?';

  @override
  String get cancel => 'Cancel';

  @override
  String get clearOrderAction => 'Clear';

  @override
  String get aiSuggested => 'Suggested by AI';

  @override
  String get add => 'Add';

  @override
  String get envBannerClose => 'Close';

  @override
  String get envErrorFileNotFound =>
      '.env file not found. Check path or create from .env.example.';

  @override
  String get envErrorWebAssetNotFound =>
      'On web: \'.env\' asset is not available (404). Use local .env or provide path via --dart-define=ENV_FILE.';

  @override
  String get envErrorNotInitialized =>
      'Environment variables not initialized. Loading .env failed.';

  @override
  String get envErrorFormatException =>
      '.env file format error. Check KEY=VALUE syntax.';

  @override
  String envErrorGeneric(Object details) {
    return 'Failed to load .env file. Details: $details';
  }

  @override
  String get aiUnavailableTitle => 'AI analysis unavailable';

  @override
  String get aiUnavailableReasonEnvNotLoaded => '.env file not loaded.';

  @override
  String get aiUnavailableReasonNoKey => 'Missing GEMINI_API_KEY in .env.';

  @override
  String get aiUnavailableReasonInvalidKey =>
      'GEMINI_API_KEY is invalid or unauthorized.';

  @override
  String get aiUnavailableReasonGeneric => 'AI analysis unavailable.';

  @override
  String get aiNoMatchesTitle => 'No matches';

  @override
  String get aiNoMatchesMessage =>
      'AI did not find products matching your description. Try different keywords or check available products.';

  @override
  String get seeAll => 'See all';

  @override
  String get analysisMatchedTitle => 'Matched products:';

  @override
  String get analysisNotFoundTitle => 'Not found:';

  @override
  String analysisNotFoundItem(Object name) {
    return '$name (not found)';
  }

  @override
  String get addAllToOrder => 'Add all to order';

  @override
  String get productsNotLoaded => 'Products are not loaded';

  @override
  String get searchProductsHint => 'Search products...';

  @override
  String productAddedToOrder(Object title) {
    return '$title added to order';
  }

  @override
  String addedProductsToOrder(Object count) {
    return 'Added $count products to order';
  }

  @override
  String get noInternetMessage => 'No internet — check connection';

  @override
  String loadProductsError(Object details) {
    return 'Failed to load products: $details';
  }

  @override
  String searchError(Object details) {
    return 'Search failed: $details';
  }

  @override
  String orderProcessError(Object details) {
    return 'Order processing failed: $details';
  }

  @override
  String get exportJson => 'Export JSON';

  @override
  String get exportJsonCopied => 'Order JSON copied to clipboard';

  @override
  String get exportEmptyOrder => 'Cannot export empty order';
}
