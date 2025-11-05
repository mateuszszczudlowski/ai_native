import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class NoResultsMessage extends StatelessWidget {
  const NoResultsMessage({
    super.key,
    required this.onTryAgain,
    required this.onSeeAll,
  });

  final VoidCallback onTryAgain;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange[200]!),
      ),
      child: Column(
        children: [
          Icon(Icons.search_off, size: 48, color: Colors.orange[600]),
          const SizedBox(height: 12),
          Text(
            l10n.aiNoMatchesTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.orange[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.aiNoMatchesMessage,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.orange[600], fontSize: 14),
          ),
          const SizedBox(height: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: onTryAgain,
                icon: const Icon(Icons.edit),
                label: Text(l10n.tryAgain),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.orange[700],
                ),
              ),
              TextButton.icon(
                onPressed: onSeeAll,
                icon: const Icon(Icons.inventory),
                label: Text(l10n.seeAll),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.orange[700],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}