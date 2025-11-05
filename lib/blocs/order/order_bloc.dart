import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/ai_repository.dart';
import '../../models/order.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final IAIRepository _aiRepository;

  OrderBloc(this._aiRepository) : super(const OrderInitial()) {
    on<ProcessOrderText>(_onProcessOrderText);
    on<AddOrderItem>(_onAddOrderItem);
    on<RemoveOrderItem>(_onRemoveOrderItem);
    on<UpdateOrderItemQuantity>(_onUpdateOrderItemQuantity);
    on<ClearOrder>(_onClearOrder);
    on<ConfirmOrder>(_onConfirmOrder);
    on<LoadOrderHistory>(_onLoadOrderHistory);
    on<SaveOrder>(_onSaveOrder);
  }

  Future<void> _onProcessOrderText(
    ProcessOrderText event,
    Emitter<OrderState> emit,
  ) async {
    emit(const OrderProcessing());

    try {
      final analysisResult = await _aiRepository.analyzeOrderText(
        event.orderText,
        event.availableProducts,
      );

      final currentItems = state is OrderLoaded
          ? (state as OrderLoaded).items
          : <OrderItem>[];

      final aiAnalysis = await _aiRepository.analyzeOrderQuality(
        analysisResult,
        event.orderText,
      );

      emit(
        OrderTextProcessed(
          suggestedItems: analysisResult.foundItems,
          currentItems: currentItems,
          processedText: event.orderText,
          aiAnalysis: [aiAnalysis],
          notFoundItems: analysisResult.notFoundItems,
        ),
      );
    } catch (e) {
      final currentItems = state is OrderLoaded
          ? (state as OrderLoaded).items
          : <OrderItem>[];

      emit(
        OrderError(
          message: 'Błąd podczas przetwarzania zamówienia: ${e.toString()}',
          currentItems: currentItems,
        ),
      );
    }
  }

  Future<void> _onAddOrderItem(
    AddOrderItem event,
    Emitter<OrderState> emit,
  ) async {
    final currentItems = _getCurrentItems();

    // Sprawdź czy produkt już istnieje w zamówieniu
    final existingItemIndex = currentItems.indexWhere(
      (item) => item.product.id == event.product.id,
    );

    List<OrderItem> updatedItems;
    if (existingItemIndex != -1) {
      // Aktualizuj ilość istniejącego produktu
      updatedItems = List.from(currentItems);
      updatedItems[existingItemIndex] = updatedItems[existingItemIndex]
          .copyWith(
            quantity: updatedItems[existingItemIndex].quantity + event.quantity,
          );
    } else {
      // Dodaj nowy produkt
      updatedItems = [
        ...currentItems,
        OrderItem(product: event.product, quantity: event.quantity),
      ];
    }

    emit(OrderLoaded(items: updatedItems));
  }

  Future<void> _onRemoveOrderItem(
    RemoveOrderItem event,
    Emitter<OrderState> emit,
  ) async {
    final currentItems = _getCurrentItems();

    final updatedItems = currentItems
        .where((item) => item.product.id.toString() != event.productId)
        .toList();

    emit(OrderLoaded(items: updatedItems));
  }

  Future<void> _onUpdateOrderItemQuantity(
    UpdateOrderItemQuantity event,
    Emitter<OrderState> emit,
  ) async {
    final currentItems = _getCurrentItems();

    if (event.quantity <= 0) {
      // Usuń produkt jeśli ilość <= 0
      add(RemoveOrderItem(event.productId));
      return;
    }

    final updatedItems = currentItems.map((item) {
      if (item.product.id.toString() == event.productId) {
        return item.copyWith(quantity: event.quantity);
      }
      return item;
    }).toList();

    emit(OrderLoaded(items: updatedItems));
  }

  Future<void> _onClearOrder(ClearOrder event, Emitter<OrderState> emit) async {
    emit(const OrderInitial());
  }

  Future<void> _onConfirmOrder(
    ConfirmOrder event,
    Emitter<OrderState> emit,
  ) async {
    final currentItems = _getCurrentItems();

    if (currentItems.isEmpty) {
      emit(
        const OrderError(
          message: 'Nie można potwierdzić pustego zamówienia',
          currentItems: [],
        ),
      );
      return;
    }

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: currentItems,
      createdAt: DateTime.now(),
      status: 'Potwierdzone',
    );

    emit(OrderConfirmed(order));

    // Zapisz zamówienie
    add(SaveOrder(order));
  }

  Future<void> _onLoadOrderHistory(
    LoadOrderHistory event,
    Emitter<OrderState> emit,
  ) async {
    try {
      // W rzeczywistej aplikacji tutaj byłoby ładowanie z bazy danych
      // Na razie zwracamy pustą listę
      emit(const OrderHistoryLoaded([]));
    } catch (e) {
      emit(
        OrderError(
          message: 'Błąd podczas ładowania historii zamówień: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onSaveOrder(SaveOrder event, Emitter<OrderState> emit) async {
    try {
      // W rzeczywistej aplikacji tutaj byłoby zapisywanie do bazy danych
    } catch (e) {
      emit(
        OrderError(
          message: 'Błąd podczas zapisywania zamówienia: ${e.toString()}',
        ),
      );
    }
  }

  List<OrderItem> _getCurrentItems() {
    if (state is OrderLoaded) {
      return (state as OrderLoaded).items;
    } else if (state is OrderTextProcessed) {
      return (state as OrderTextProcessed).currentItems;
    } else if (state is OrderError) {
      return (state as OrderError).currentItems;
    }
    return [];
  }
}
