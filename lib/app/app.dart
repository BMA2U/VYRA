import 'package:flutter/material.dart';

import 'package:vyra/l10n/generated/app_localizations.dart';

import 'router.dart';
import 'theme/app_theme.dart';

/// Root widget configuring theming, routing, and localization for VYRA.
class VyraApp extends StatelessWidget {
  const VyraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      // Default to Arabic until user language perference is persisted in settings
      locale: const Locale('ar'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
