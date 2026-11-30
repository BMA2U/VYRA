import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vyra/app/app.dart';

void main() {
  testWidgets('VyraApp renders localized dashboard smoke test', (
    WidgetTester tester,
  ) async {
    // Wrap VyraApp in ProviderScope to mirror the production entry point.
    await tester.pumpWidget(const ProviderScope(child: VyraApp()));
    await tester.pumpAndSettle();

    // Verify Arabic localization strings from app_ar.arb are rendered.
    expect(find.text('فيرا'), findsOneWidget);
    expect(find.text('مرحباً بك في فيرا'), findsOneWidget);
    expect(find.text('المنتجات'), findsOneWidget);
    expect(find.text('المخزون'), findsOneWidget);
    expect(find.text('المبيعات'), findsOneWidget);
  });
}
