import 'package:flutter/material.dart';
import 'package:ai_native/models/order.dart';

class AnalysisResultItem extends StatelessWidget {
  const AnalysisResultItem({
    super.key,
    required this.item,
    required this.onUpdateQuantity,
  });

  final OrderItem item;
  final void Function(OrderItem, int) onUpdateQuantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          if (item.product.image != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                item.product.image!,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 40,
                    height: 40,
                    color: Colors.grey[200],
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.shopping_bag),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black38,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '\$${item.product.price.toStringAsFixed(2)} x ${item.quantity}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => onUpdateQuantity(item, item.quantity - 1),
                icon: const Icon(Icons.remove_circle_outline),
                iconSize: 20,
              ),
              Text(
                '${item.quantity}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () => onUpdateQuantity(item, item.quantity + 1),
                icon: const Icon(Icons.add_circle_outline),
                iconSize: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}