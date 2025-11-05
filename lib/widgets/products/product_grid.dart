import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/blocs/order/order_bloc.dart';
import 'package:ai_native/blocs/order/order_event.dart';
import 'package:ai_native/models/product.dart';
import 'package:ai_native/widgets/product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    super.key,
    required this.products,
    required this.onAddToOrder,
  });

  final List<Product> products;
  final void Function(Product) onAddToOrder;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onAddToOrder: () {
            context.read<OrderBloc>().add(
              AddOrderItem(product: product, quantity: 1),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  AppLocalizations.of(context).productAddedToOrder(product.title),
                ),
                duration: const Duration(seconds: 2),
              ),
            );
            onAddToOrder(product);
          },
        );
      },
    );
  }
}