import 'package:calendar_planner_view/calendar_planner_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Jalali calendar renders and pages by Jalali months', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    var selected = DateTime(2024, 3, 20);
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: FlexibleDatePicker(
              selectedDate: selected,
              onDateChanged: (date) => selected = date,
              isJalali: true,
              outsideDaysVisible: false,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('فروردین ۱۴۰۳'), findsOneWidget);
    expect(find.text('ش'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pump();
    expect(find.text('اردیبهشت ۱۴۰۳'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pump();
    expect(find.text('اسفند ۱۴۰۲'), findsOneWidget);

    await tester.tap(find.text('۱۰'));
    await tester.pump();
    expect(selected.year, 2024);
    expect(selected.month, 2);
    expect(selected.day, 29);

    expect(tester.takeException(), isNull);
  });

  testWidgets('Gregorian calendar stays unchanged when isJalali is false', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FlexibleDatePicker(
            selectedDate: DateTime(2024, 3, 20),
            onDateChanged: (_) {},
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('RTL Jalali month header mirrors navigation chevrons', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: FlexibleDatePicker(
              selectedDate: DateTime(2024, 3, 20),
              onDateChanged: (_) {},
              isJalali: true,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final nextButton = tester.getCenter(find.byIcon(Icons.chevron_right));
    final previousButton = tester.getCenter(find.byIcon(Icons.chevron_left));
    expect(nextButton.dx, lessThan(previousButton.dx));

    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pump();
    expect(find.text('اردیبهشت ۱۴۰۳'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pump();
    expect(find.text('فروردین ۱۴۰۳'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('event dots do not overflow Jalali month day cells', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 580));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime.now();
    final events = [
      CalendarEvent(
        title: 'Meeting',
        startTime: DateTime(now.year, now.month, now.day, 10),
      ),
      CalendarEvent(
        title: 'Standup',
        startTime: DateTime(now.year, now.month, now.day, 12),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 340,
              child: FlexibleDatePicker(
                selectedDate: now,
                onDateChanged: (_) {},
                isJalali: true,
                events: events,
                dayNumberStyle: const TextStyle(fontSize: 22),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
