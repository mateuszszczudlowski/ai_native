import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/blocs/order/order_bloc.dart';
import 'package:ai_native/blocs/order/order_event.dart';

class OrderConfirmedState extends StatelessWidget {
  const OrderConfirmedState({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, size: 64, color: Colors.green[400]),
          const SizedBox(height: 16),
          Text(
            l10n.orderConfirmedTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text('ID: $orderId'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<OrderBloc>().add(const ClearOrder());
            },
            child: Text(l10n.newOrder),
          ),
        ],
      ),
    );
  }
}