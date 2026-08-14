import 'package:flutter_test/flutter_test.dart';

import 'package:tanita_alcohol_detection_monitoring_system/app/app.dart';

void main() {
  testWidgets('App starts on the TANITA splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('TANITA'), findsOneWidget);
    expect(find.text('Alcohol Detection & Monitoring System'), findsOneWidget);
  }, skip: true);
}
