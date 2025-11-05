import 'package:equatable/equatable.dart';
import '../../models/order.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderProcessing extends OrderState {
  const OrderProcessing();
}

class OrderLoaded extends OrderState {
  final List<OrderItem> items;
  final String? lastProcessedText;
  final List<String> aiSuggestions;

  const OrderLoaded({
    required this.items,
    this.lastProcessedText,
    this.aiSuggestions = const [],
  });

  double get totalAmount => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  OrderLoaded copyWith({
    List<OrderItem>? items,
    String? lastProcessedText,
    List<String>? aiSuggestions,
  }) {
    return OrderLoaded(
      items: items ?? this.items,
      lastProcessedText: lastProcessedText ?? this.lastProcessedText,
      aiSuggestions: aiSuggestions ?? this.aiSuggestions,
    );
  }

  @override
  List<Object?> get props => [items, lastProcessedText, aiSuggestions];
}

class OrderError extends OrderState {
  final String message;
  final List<OrderItem> currentItems;

  const OrderError({
    required this.message,
    this.currentItems = const [],
  });

  @override
  List<Object?> get props => [message, currentItems];
}

class OrderConfirmed extends OrderState {
  final Order order;

  const OrderConfirmed(this.order);

  @override
  List<Object?> get props => [order];
}

class OrderHistoryLoaded extends OrderState {
  final List<Order> orders;

  const OrderHistoryLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class OrderTextProcessed extends OrderState {
  final List<OrderItem> suggestedItems;
  final List<OrderItem> currentItems;
  final String processedText;
  final List<String> aiAnalysis;
  final List<String> notFoundItems;

  const OrderTextProcessed({
    required this.suggestedItems,
    required this.currentItems,
    required this.processedText,
    this.aiAnalysis = const [],
    this.notFoundItems = const [],
  });

  @override
  List<Object?> get props => [suggestedItems, currentItems, processedText, aiAnalysis, notFoundItems];
}