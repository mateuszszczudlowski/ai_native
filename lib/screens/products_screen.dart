import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/product/product_bloc.dart';
import '../blocs/product/product_event.dart';
import '../blocs/product/product_state.dart';
import '../blocs/order/order_bloc.dart';
import '../blocs/order/order_event.dart';
import '../widgets/products_widgets.dart';
import '../models/order.dart';
import '../repositories/ai_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _aiAnalysisController = TextEditingController();
  Timer? _debounceTimer;

  bool _isAnalyzing = false;
  AIAnalysisResult? _aiAnalysisResults;
  String? _analysisError;
  bool _aiDisabled = false;

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(const LoadProducts());

    // Add listener for real-time search with debounce
    _searchController.addListener(() {
      final query = _searchController.text.trim();

      // Cancel previous timer
      _debounceTimer?.cancel();

      // Set new timer with 300ms delay
      _debounceTimer = Timer(const Duration(milliseconds: 300), () {
        if (query.length >= 3) {
          context.read<ProductBloc>().add(SearchProducts(query));
        } else {
          context.read<ProductBloc>().add(const LoadProducts());
        }
      });
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _aiAnalysisController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.productsTitle),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ProductBloc>().add(const RefreshProducts());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ProductSearchField(controller: _searchController),
          Builder(
            builder: (context) {
              final l10n = AppLocalizations.of(context);
              String reason;
              if (!dotenv.isInitialized) {
                reason = l10n.aiUnavailableReasonEnvNotLoaded;
              } else {
                final key = dotenv.env['GEMINI_API_KEY'] ?? '';
                if (key.isEmpty) {
                  reason = l10n.aiUnavailableReasonNoKey;
                } else if (_aiDisabled) {
                  reason = l10n.aiUnavailableReasonInvalidKey;
                } else {
                  reason = l10n.aiUnavailableReasonGeneric;
                }
              }
              final unavailable = _analysisError != null
                  ? _mapErrorMessage(_analysisError!, l10n)
                  : reason;
              return AIAnalysisSection(
                isAiConfigured: _isAiConfigured(),
                aiDisabled: _aiDisabled,
                analysisError: _analysisError,
                isAnalyzing: _isAnalyzing,
                aiAnalysisController: _aiAnalysisController,
                onAnalyze: _performAIAnalysis,
                onClear: _clearAnalysis,
                onTryAgain: () {
                  _aiAnalysisController.clear();
                  setState(() {
                    _aiAnalysisResults = null;
                  });
                },
                onSeeAll: () {
                  setState(() {
                    _aiAnalysisResults = null;
                  });
                },
                foundItems: _aiAnalysisResults?.foundItems ?? [],
                notFoundItems: _aiAnalysisResults?.notFoundItems ?? [],
                onAddAllToOrder: _addAllToOrder,
                onUpdateQuantity: _updateQuantity,
                unavailableMessage: unavailable,
              );
            },
          ),
          SearchResultsInfo(searchController: _searchController),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductInitial) {
                  return Center(
                    child: Text(
                      AppLocalizations.of(context).refreshInstruction,
                    ),
                  );
                } else if (state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.errorTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            _mapErrorMessage(state.message, l10n),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ProductBloc>().add(
                              const LoadProducts(),
                            );
                          },
                          child: Text(l10n.tryAgain),
                        ),
                      ],
                    ),
                  );
                } else if (state is ProductEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.emptyProductsTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.emptyProductsMessage,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  );
                } else if (state is ProductLoaded) {
                  return ProductGrid(
                    products: state.products,
                    onAddToOrder: (p) {},
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  bool _isAiConfigured() {
    // Jeśli dotenv nie został poprawnie załadowany (np. brak pliku .env),
    // nie próbuj odczytywać zmiennych środowiskowych.
    if (!dotenv.isInitialized) {
      return false;
    }

    final key = dotenv.env['GEMINI_API_KEY'] ?? '';
    return key.isNotEmpty;
  }

  void _performAIAnalysis() async {
    final text = _aiAnalysisController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _isAnalyzing = true;
      _analysisError = null;
      _aiAnalysisResults = null;
    });

    try {
      final productState = context.read<ProductBloc>().state;
      if (productState is! ProductLoaded) {
        throw Exception(AppLocalizations.of(context).productsNotLoaded);
      }

      final results = await GetIt.instance<IAIRepository>().analyzeOrderText(
        text,
        productState.products,
      );

      setState(() {
        _aiAnalysisResults = results;
        _isAnalyzing = false;
      });
    } catch (e) {
      final msg = e.toString();
      final keyProblem =
          msg.contains('GEMINI_API_KEY') ||
          msg.contains('Unauthorized') ||
          msg.contains('API key') ||
          msg.contains('permission') ||
          msg.contains('invalid');
      setState(() {
        _analysisError = msg;
        _isAnalyzing = false;
        if (keyProblem) {
          _aiDisabled = true;
        }
      });
    }
  }

  void _clearAnalysis() {
    setState(() {
      _aiAnalysisController.clear();
      _aiAnalysisResults = null;
      _analysisError = null;
    });
  }

  void _updateQuantity(OrderItem item, int newQuantity) {
    if (newQuantity <= 0) {
      setState(() {
        _aiAnalysisResults?.foundItems.removeWhere(
          (i) => i.product.id == item.product.id,
        );
      });
    } else {
      setState(() {
        final index = _aiAnalysisResults?.foundItems.indexWhere(
          (i) => i.product.id == item.product.id,
        );
        if (index != null && index >= 0) {
          _aiAnalysisResults!.foundItems[index] = OrderItem(
            product: item.product,
            quantity: newQuantity,
          );
        }
      });
    }
  }

  void _addAllToOrder() {
    if (_aiAnalysisResults == null || _aiAnalysisResults!.foundItems.isEmpty) {
      return;
    }

    for (final item in _aiAnalysisResults!.foundItems) {
      context.read<OrderBloc>().add(
        AddOrderItem(product: item.product, quantity: item.quantity),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(
            context,
          ).addedProductsToOrder(_aiAnalysisResults!.foundItems.length),
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    _clearAnalysis();
  }

  String _mapErrorMessage(String message, AppLocalizations l10n) {
    if (message.contains('Brak internetu') || message.contains('No internet')) {
      return l10n.noInternetMessage;
    }
    // Map known product errors to localized templates
    final lower = message.toLowerCase();
    if (lower.startsWith('błąd podczas ładowania produktów') ||
        lower.startsWith('failed to load products')) {
      final details = _extractDetails(message);
      return l10n.loadProductsError(details);
    }
    if (lower.startsWith('błąd podczas wyszukiwania') ||
        lower.startsWith('search failed')) {
      final details = _extractDetails(message);
      return l10n.searchError(details);
    }
    return message;
  }

  String _extractDetails(String message) {
    final idx = message.indexOf(':');
    if (idx != -1 && idx + 1 < message.length) {
      return message.substring(idx + 1).trim();
    }
    return message;
  }
}
