import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/models/order.dart';
import 'analysis_result_item.dart';

class AnalysisResults extends StatelessWidget {
  const AnalysisResults({
    super.key,
    required this.foundItems,
    required this.notFoundItems,
    required this.onAddAllToOrder,
    required this.onUpdateQuantity,
  });

  final List<OrderItem> foundItems;
  final List<String> notFoundItems;
  final VoidCallback onAddAllToOrder;
  final void Function(OrderItem, int) onUpdateQuantity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green[600]),
              const SizedBox(width: 8),
              Text(
                l10n.analysisMatchedTitle,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...(foundItems.map(
            (item) => AnalysisResultItem(
              item: item,
              onUpdateQuantity: onUpdateQuantity,
            ),
          )),
          if (notFoundItems.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.warning, color: Colors.red[600]),
                const SizedBox(width: 8),
                Text(
                  l10n.analysisNotFoundTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...(notFoundItems.map(
              (productName) => Container(
                margin: const EdgeInsets.only(bottom: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.red[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.close, color: Colors.red[600], size: 16),
                    const SizedBox(width: 8),
                    Text(
                      AppLocalizations.of(context).analysisNotFoundItem(productName),
                      style: TextStyle(color: Colors.red[700], fontSize: 14),
                    ),
                  ],
                ),
              ),
            )),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onAddAllToOrder,
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(AppLocalizations.of(context).addAllToOrder),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[600],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}