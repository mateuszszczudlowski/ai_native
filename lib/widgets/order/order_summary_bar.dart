import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/blocs/order/order_bloc.dart';
import 'package:ai_native/blocs/order/order_event.dart';
import 'package:ai_native/blocs/order/order_state.dart';
import 'package:ai_native/models/order.dart';

class OrderSummaryBar extends StatelessWidget {
  const OrderSummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        final l10n = AppLocalizations.of(context);
        List<OrderItem> items = [];

        if (state is OrderLoaded) {
          items = state.items;
        } else if (state is OrderError) {
          items = state.currentItems;
        }

        if (items.isEmpty) {
          return const SizedBox.shrink();
        }

        final totalAmount = items.fold<double>(
          0.0,
          (sum, item) => sum + item.totalPrice,
        );
        final totalItems = items.fold<int>(
          0,
          (sum, item) => sum + item.quantity,
        );

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey[200]!)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(.1.toInt()),
                blurRadius: 4,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.productsCount(totalItems),
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    Text(
                      '${l10n.totalLabel} \$${totalAmount.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<OrderBloc>().add(const ConfirmOrder());
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: Text(l10n.confirm),
              ),
            ],
          ),
        );
      },
    );
  }
}