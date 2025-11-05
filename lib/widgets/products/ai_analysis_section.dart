import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'analysis_results.dart';
import 'ai_unavailable_message.dart';
import 'no_results_message.dart';
import 'package:ai_native/models/order.dart';

class AIAnalysisSection extends StatelessWidget {
  const AIAnalysisSection({
    super.key,
    required this.isAiConfigured,
    required this.aiDisabled,
    required this.analysisError,
    required this.isAnalyzing,
    required this.aiAnalysisController,
    required this.onAnalyze,
    required this.onClear,
    required this.onTryAgain,
    required this.onSeeAll,
    required this.foundItems,
    required this.notFoundItems,
    required this.onAddAllToOrder,
    required this.onUpdateQuantity,
    required this.unavailableMessage,
  });

  final bool isAiConfigured;
  final bool aiDisabled;
  final String? analysisError;
  final bool isAnalyzing;
  final TextEditingController aiAnalysisController;
  final VoidCallback onAnalyze;
  final VoidCallback onClear;
  final VoidCallback onTryAgain;
  final VoidCallback onSeeAll;
  final List<OrderItem> foundItems;
  final List<String> notFoundItems;
  final VoidCallback onAddAllToOrder;
  final void Function(OrderItem, int) onUpdateQuantity;
  final String unavailableMessage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (aiDisabled || !isAiConfigured) {
      return AIUnavailableMessage(message: unavailableMessage);
    }

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology, color: Colors.green[700]),
              const SizedBox(width: 8),
              Text(
                l10n.aiTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l10n.aiPrompt, style: TextStyle(color: Colors.grey[600])),
          const SizedBox(height: 12),
          TextField(
            controller: aiAnalysisController,
            maxLines: 2,
            style: const TextStyle(color: Colors.black, fontSize: 16),
            decoration: InputDecoration(
              hintText: l10n.aiHint,
              hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: isAnalyzing ? null : onAnalyze,
                  icon: isAnalyzing
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.search),
                  label: Text(isAnalyzing ? l10n.aiAnalyzing : l10n.aiAnalyze),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey[300],
                    disabledIconColor: Colors.grey[500],
                    disabledForegroundColor: Colors.grey[500],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: isAnalyzing ? null : onClear,
                icon: const Icon(Icons.clear),
                tooltip: l10n.clear,
              ),
            ],
          ),
          if (analysisError != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.red[600]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      analysisError!,
                      style: TextStyle(color: Colors.red[600]),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (foundItems.isNotEmpty) ...[
            const SizedBox(height: 12),
            AnalysisResults(
              foundItems: foundItems,
              notFoundItems: notFoundItems,
              onAddAllToOrder: onAddAllToOrder,
              onUpdateQuantity: onUpdateQuantity,
            ),
          ] else if (foundItems.isEmpty && notFoundItems.isNotEmpty) ...[
            const SizedBox(height: 12),
            NoResultsMessage(onTryAgain: onTryAgain, onSeeAll: onSeeAll),
          ]
        ],
      ),
    );
  }
}