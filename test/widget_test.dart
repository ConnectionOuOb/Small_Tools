import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:small_tools/main.dart';

void main() {
  testWidgets('home shows day tools and can switch language', (tester) async {
    await tester.pumpWidget(const SmallTools());
    expect(find.text('工具箱'), findsOneWidget);
    expect(find.text('日數計算'), findsWidgets);
    expect(find.text('尚未選擇日期。'), findsOneWidget);

    await tester.tap(find.byTooltip('切換為英文'));
    await tester.pumpAndSettle();
    expect(find.text('ToolBox'), findsOneWidget);
    expect(find.text('Day Counter'), findsWidgets);
    expect(find.text('No date selected yet.'), findsOneWidget);

    await tester.tap(find.text('Day Duration'));
    await tester.pumpAndSettle();
    expect(find.text('Pick start date'), findsOneWidget);
    expect(find.text('Pick end date'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('day counter keeps the picked date after switching tabs',
      (tester) async {
    await tester.pumpWidget(const SmallTools());
    await tester.tap(find.text('選擇起始日'));
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);

    await tester.tap(
        find.text('確定').evaluate().isEmpty ? find.text('OK') : find.text('確定'));
    await tester.pumpAndSettle();
    expect(find.textContaining('起始日:'), findsOneWidget);

    await tester.tap(find.text('日期區間'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('日數計算'));
    await tester.pumpAndSettle();
    expect(find.textContaining('起始日:'), findsOneWidget);
  });

  testWidgets('duration shows an error when the end date is earlier',
      (tester) async {
    await tester.pumpWidget(const SmallTools());
    await tester.tap(find.text('日期區間'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('選擇結束日'));
    await tester.pumpAndSettle();
    await tester.tap(
        find.text('確定').evaluate().isEmpty ? find.text('OK') : find.text('確定'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('選擇起始日'));
    await tester.pumpAndSettle();
    // Move to the next month if possible so start is after the previously
    // accepted end (today). If the calendar cannot advance, skip the assert.
    final nextMonth = find.byTooltip('Next month');
    final nextMonthZh = find.byTooltip('下個月');
    if (nextMonth.evaluate().isNotEmpty) {
      await tester.tap(nextMonth);
    } else if (nextMonthZh.evaluate().isNotEmpty) {
      await tester.tap(nextMonthZh);
    }
    await tester.pumpAndSettle();
    await tester.tap(find.text('15'));
    await tester.pumpAndSettle();
    await tester.tap(
        find.text('確定').evaluate().isEmpty ? find.text('OK') : find.text('確定'));
    await tester.pumpAndSettle();

    expect(find.text('結束日不可早於起始日。'), findsOneWidget);
  });
}
