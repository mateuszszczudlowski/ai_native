import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/blocs/product/product_bloc.dart';
import 'package:ai_native/blocs/product/product_state.dart';

class SearchResultsInfo extends StatelessWidget {
  const SearchResultsInfo({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoaded &&
            state.searchQuery != null &&
            state.searchQuery!.length >= 3) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  l10n.searchFound(state.products.length, state.searchQuery!),
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const Spacer(),
                if (state.searchQuery!.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      searchController.clear();
                    },
                    child: Text(
                      l10n.clear,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}