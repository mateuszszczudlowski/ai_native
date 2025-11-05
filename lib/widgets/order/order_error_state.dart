import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class OrderErrorState extends StatelessWidget {
  const OrderErrorState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
          const SizedBox(height: 16),
          Text(
            l10n.errorTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(_mapOrderErrorMessage(message, l10n), textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }

  String _mapOrderErrorMessage(String message, AppLocalizations l10n) {
    if (message.contains('Brak internetu') || message.contains('No internet')) {
      return l10n.noInternetMessage;
    }
    final lower = message.toLowerCase();
    if (lower.startsWith('błąd podczas przetwarzania zamówienia') ||
        lower.startsWith('order processing failed')) {
      final idx = message.indexOf(':');
      final details = idx != -1 && idx + 1 < message.length
          ? message.substring(idx + 1).trim()
          : message;
      return l10n.orderProcessError(details);
    }
    return message;
  }
}