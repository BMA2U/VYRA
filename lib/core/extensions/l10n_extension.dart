import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

/// Provides concise access to [AppLocalizations] from any [BuildContext].
extension LocalizationExtension on BuildContext {
  /// Returns the current locale's localized strings.
  ///
  /// Throws if called outside a [MaterialApp] configured with [AppLocalizations].
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
