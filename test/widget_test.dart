import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:small_tools/logic/dates.dart';
import 'package:small_tools/main.dart';

void main() {
  test('calendar day helpers ignore time of day', () {
    final start = DateTime(2024, 1, 1, 23, 30);
    final end = DateTime(2024, 1, 3, 1, 0);
    expect(calendarDaysBetween(start, end), 2);
    expect(inclusiveDaysBetween(start, end), 3);
  });

  testWidgets('home shows day tools and can switch language', (tester) async {
    await tester.pumpWidget(const SmallTools());
    expect(find.text('工具箱'), findsOneWidget);
    expect(find.text('日數計算'), findsWidgets);

    await tester.tap(find.byTooltip('語言'));
    await tester.pumpAndSettle();
    expect(find.text('ToolBox'), findsOneWidget);
    expect(find.text('Day Counter'), findsWidgets);

    await tester.tap(find.text('Day Duration'));
    await tester.pumpAndSettle();
    expect(find.text('Pick start date'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
