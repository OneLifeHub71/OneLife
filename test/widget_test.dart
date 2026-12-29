import 'package:flutter_test/flutter_test.dart';
import 'package:onelife/main.dart';

void main() {
  testWidgets('OneLife home screen renders', (tester) async {
    await tester.pumpWidget(const OneLifeApp());
    expect(find.text('OneLife'), findsOneWidget);
    expect(find.text('Good morning!'), findsOneWidget);
  });
}
