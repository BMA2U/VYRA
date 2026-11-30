// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'فيرا';

  @override
  String get dashboardWelcome => 'مرحباً بك في فيرا';

  @override
  String get dashboardSubtitle => 'نظامك الذكي لإدارة أعمالك ومخزونك';

  @override
  String get dashboardProductsTitle => 'المنتجات';

  @override
  String get dashboardProductsSubtitle => 'إدارة المنتجات والأصناف والباركود';

  @override
  String get dashboardInventoryTitle => 'المخزون';

  @override
  String get dashboardInventorySubtitle => 'متابعة الكميات وحركة المخزون';

  @override
  String get dashboardSalesTitle => 'المبيعات';

  @override
  String get dashboardSalesSubtitle => 'إدارة نقاط البيع والفواتير';
}
