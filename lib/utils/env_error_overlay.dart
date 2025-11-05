import 'package:flutter/material.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class EnvErrorOverlay extends StatefulWidget {
  const EnvErrorOverlay({super.key, required this.child, this.errorMessage});

  final Widget child;
  final String? errorMessage;

  @override
  State<EnvErrorOverlay> createState() => _EnvErrorOverlayState();
}

class _EnvErrorOverlayState extends State<EnvErrorOverlay> {
  bool _bannerShown = false;

  String _humanizeEnvError(String raw) {
    final l10n = AppLocalizations.of(context);
    final msg = raw.toLowerCase();
    if (msg.contains('filenotfound') || msg.contains('no such file') || msg.contains('404')) {
      return l10n.envErrorFileNotFound;
    }
    if (msg.contains('failed to fetch') || msg.contains('assets/.env')) {
      return l10n.envErrorWebAssetNotFound;
    }
    if (msg.contains('notinitializederror')) {
      return l10n.envErrorNotInitialized;
    }
    if (msg.contains('formatexception')) {
      return l10n.envErrorFormatException;
    }
    return l10n.envErrorGeneric(raw);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeShowBanner();
  }

  void _maybeShowBanner() {
    if (_bannerShown) return;
    final msg = widget.errorMessage;
    if (msg == null || msg.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final messenger = ScaffoldMessenger.of(context);
      messenger.showMaterialBanner(
        MaterialBanner(
          padding: EdgeInsets.all(10.0),
          content: Text(_humanizeEnvError(msg)),
          leading: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
          ),
          actions: [
            TextButton(
              onPressed: () => messenger.hideCurrentMaterialBanner(),
              child: Text(AppLocalizations.of(context).envBannerClose),
            ),
          ],
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
      );
      _bannerShown = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
