import 'package:flutter_test/flutter_test.dart';
import 'package:sairkarlo/data.dart';
import 'package:sairkarlo/main.dart';

void main() {
  test('formatPkr groups thousands', () {
    expect(formatPkr(6500), 'PKR 6,500');
    expect(formatPkr(24500), 'PKR 24,500');
    expect(formatPkr(100000), 'PKR 100,000');
  });

  testWidgets('app shows destinations and bottom navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SairKarLoApp());

    expect(find.text('Discover More. Travel Smarter.'), findsOneWidget);
    expect(find.text('Hunza'), findsWidgets);
    expect(find.text('Hotels'), findsWidgets);
    expect(find.text('Checklist'), findsOneWidget);
  });
}
