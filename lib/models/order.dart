import 'package:equatable/equatable.dart';
import 'product.dart';

class OrderItem extends Equatable {
  final Product product;
  final int quantity;

  const OrderItem({
    required this.product,
    required this.quantity,
  });

  double get totalPrice => product.price * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      product: Product.fromJson(json['product']),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  OrderItem copyWith({
    Product? product,
    int? quantity,
  }) {
    return OrderItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];

  @override
  String toString() {
    return 'OrderItem(product: ${product.title}, quantity: $quantity, total: \$${totalPrice.toStringAsFixed(2)})';
  }
}

class AIAnalysisResult extends Equatable {
  final List<OrderItem> foundItems;
  final List<String> notFoundItems;

  const AIAnalysisResult({
    required this.foundItems,
    required this.notFoundItems,
  });

  bool get hasPartialMatch => foundItems.isNotEmpty && notFoundItems.isNotEmpty;
  bool get hasFullMatch => foundItems.isNotEmpty && notFoundItems.isEmpty;
  bool get hasNoMatch => foundItems.isEmpty && notFoundItems.isNotEmpty;

  @override
  List<Object?> get props => [foundItems, notFoundItems];
}

class Order extends Equatable {
  final String id;
  final List<OrderItem> items;
  final DateTime createdAt;
  final String status;

  const Order({
    required this.id,
    required this.items,
    required this.createdAt,
    this.status = 'Niedopasowane',
  });

  double get totalAmount => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get totalQuantity => items.fold(0.0, (sum, item) => sum + item.quantity);

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
      createdAt: DateTime.parse(json['createdAt']),
      status: json['status'] as String? ?? 'Niedopasowane',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'status': status,
    };
  }

  Order copyWith({
    String? id,
    List<OrderItem>? items,
    DateTime? createdAt,
    String? status,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, items, createdAt, status];

  @override
  String toString() {
    return 'Order(id: $id, items: ${items.length}, total: \$${totalAmount.toStringAsFixed(2)}, status: $status)';
  }
}