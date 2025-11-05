import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/order.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order/order_bloc.dart';
import '../blocs/order/order_event.dart';
import '../blocs/order/order_state.dart';
import '../widgets/order_widgets.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.orderTitle),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: l10n.exportJson,
            onPressed: _exportOrderJson,
          ),
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () {
              _showClearOrderDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<OrderBloc, OrderState>(
              builder: (context, state) {
                if (state is OrderInitial) {
                  return const OrderEmptyState();
                } else if (state is OrderLoaded) {
                  return OrderItemsList(items: state.items);
                } else if (state is OrderError) {
                  return OrderErrorState(message: state.message);
                } else if (state is OrderConfirmed) {
                  return OrderConfirmedState(orderId: state.order.id);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          const OrderSummaryBar(),
        ],
      ),
    );
  }

  void _showClearOrderDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).clearOrderTitle),
        content: Text(AppLocalizations.of(context).clearOrderMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<OrderBloc>().add(const ClearOrder());
            },
            child: Text(AppLocalizations.of(context).clearOrderAction),
          ),
        ],
      ),
    );
  }

  void _exportOrderJson() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final state = context.read<OrderBloc>().state;

    // If already confirmed, export that order
    if (state is OrderConfirmed) {
      final itemsJson = state.order.items
          .map((i) => {
                'title': i.product.title,
                'price': i.product.price,
                'quantity': i.quantity,
              })
          .toList();
      final totalRaw = state.order.items.fold(
        0.0,
        (sum, i) => sum + i.product.price * i.quantity,
      );
      final total = double.parse(totalRaw.toStringAsFixed(2));
      final jsonString = jsonEncode({'items': itemsJson, 'total': total});
      await Clipboard.setData(ClipboardData(text: jsonString));
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportJsonCopied)));
      return;
    }

    // Otherwise, export current items as a draft order
    List<OrderItem> items = [];
    if (state is OrderLoaded) {
      items = state.items;
    } else if (state is OrderError) {
      items = state.currentItems;
    } else if (state is OrderTextProcessed) {
      items = state.currentItems;
    }

    if (items.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.exportEmptyOrder)));
      return;
    }

    final itemsJson = items
        .map((i) => {
              'title': i.product.title,
              'price': i.product.price,
              'quantity': i.quantity,
            })
        .toList();
    final totalRaw = items.fold(
      0.0,
      (sum, i) => sum + i.product.price * i.quantity,
    );
    final total = double.parse(totalRaw.toStringAsFixed(2));
    final jsonString = jsonEncode({'items': itemsJson, 'total': total});
    await Clipboard.setData(ClipboardData(text: jsonString));
    messenger.showSnackBar(SnackBar(content: Text(l10n.exportJsonCopied)));
  }
}
