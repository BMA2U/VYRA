// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VYRA';

  @override
  String get dashboardWelcome => 'Welcome to VYRA';

  @override
  String get dashboardSubtitle =>
      'Your smart system to manage your business and inventory';

  @override
  String get dashboardProductsTitle => 'Products';

  @override
  String get dashboardProductsSubtitle =>
      'Manage products, categories, and barcodes';

  @override
  String get dashboardInventoryTitle => 'Inventory';

  @override
  String get dashboardInventorySubtitle =>
      'Track stock quantities and movements';

  @override
  String get dashboardSalesTitle => 'Sales';

  @override
  String get dashboardSalesSubtitle => 'Manage POS and sales invoices';
}
