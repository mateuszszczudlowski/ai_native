import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_native/blocs/order/order_bloc.dart';
import 'package:ai_native/blocs/order/order_event.dart';
import 'package:ai_native/models/order.dart';
import 'package:ai_native/widgets/order_item_card.dart';
import 'order_empty_state.dart';

class OrderItemsList extends StatelessWidget {
  const OrderItemsList({super.key, required this.items});

  final List<OrderItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const OrderEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return OrderItemCard(
          item: item,
          onQuantityChanged: (quantity) {
            context.read<OrderBloc>().add(
              UpdateOrderItemQuantity(
                productId: item.product.id.toString(),
                quantity: quantity,
              ),
            );
          },
          onRemove: () {
            context.read<OrderBloc>().add(
              RemoveOrderItem(item.product.id.toString()),
            );
          },
        );
      },
    );
  }
}