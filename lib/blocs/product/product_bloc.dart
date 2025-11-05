import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/product_repository.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final IProductRepository _repository;

  ProductBloc(this._repository) : super(const ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<SearchProducts>(_onSearchProducts);
    on<RefreshProducts>(_onRefreshProducts);
    on<ClearProducts>(_onClearProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());

    try {
      final products = await _repository.getProducts(limit: event.limit ?? 50);

      if (products.isEmpty) {
        emit(const ProductEmpty('Brak dostępnych produktów'));
      } else {
        emit(ProductLoaded(products: products));
      }
    } catch (e) {
      emit(ProductError('Błąd podczas ładowania produktów: ${e.toString()}'));
    }
  }

  Future<void> _onSearchProducts(
    SearchProducts event,
    Emitter<ProductState> emit,
  ) async {
    if (event.query.trim().length < 3) {
      add(const LoadProducts());
      return;
    }

    emit(const ProductLoading());

    try {
      final products = await _repository.searchProducts(event.query);

      if (products.isEmpty) {
        emit(
          ProductEmpty(
            'Nie znaleziono produktów dla zapytania: "${event.query}"',
          ),
        );
      } else {
        emit(ProductLoaded(products: products, searchQuery: event.query));
      }
    } catch (e) {
      emit(ProductError('Błąd podczas wyszukiwania: ${e.toString()}'));
    }
  }

  Future<void> _onRefreshProducts(
    RefreshProducts event,
    Emitter<ProductState> emit,
  ) async {
    if (state is ProductLoaded) {
      final currentState = state as ProductLoaded;

      if (currentState.searchQuery != null) {
        add(SearchProducts(currentState.searchQuery!));
      } else {
        add(const LoadProducts());
      }
    } else {
      add(const LoadProducts());
    }
  }

  Future<void> _onClearProducts(
    ClearProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductInitial());
  }
}
