import 'package:flutter_test/flutter_test.dart';
import 'package:katariya_jewellery_native/app/jewellery_app.dart';

void main() {
  testWidgets('application opens the login screen after splash', (tester) async {
    await tester.pumpWidget(const JewelleryApp());
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
