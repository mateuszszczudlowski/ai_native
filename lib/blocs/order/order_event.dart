import 'package:equatable/equatable.dart';
import '../../models/order.dart';
import '../../models/product.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class ProcessOrderText extends OrderEvent {
  final String orderText;
  final List<Product> availableProducts;
  
  const ProcessOrderText({
    required this.orderText,
    required this.availableProducts,
  });

  @override
  List<Object?> get props => [orderText, availableProducts];
}

class AddOrderItem extends OrderEvent {
  final Product product;
  final int quantity;
  
  const AddOrderItem({
    required this.product,
    required this.quantity,
  });

  @override
  List<Object?> get props => [product, quantity];
}

class RemoveOrderItem extends OrderEvent {
  final String productId;
  
  const RemoveOrderItem(this.productId);

  @override
  List<Object?> get props => [productId];
}

class UpdateOrderItemQuantity extends OrderEvent {
  final String productId;
  final int quantity;
  
  const UpdateOrderItemQuantity({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [productId, quantity];
}

class ClearOrder extends OrderEvent {
  const ClearOrder();
}

class ConfirmOrder extends OrderEvent {
  const ConfirmOrder();
}

class LoadOrderHistory extends OrderEvent {
  const LoadOrderHistory();
}

class SaveOrder extends OrderEvent {
  final Order order;
  
  const SaveOrder(this.order);

  @override
  List<Object?> get props => [order];
}