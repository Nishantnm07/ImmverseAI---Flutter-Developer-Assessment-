
import 'package:flutter_ecommerce_assessment/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('E-commerce app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EcommerceApp());
    await tester.pump();

    expect(find.byType(EcommerceApp), findsOneWidget);
  });
}
