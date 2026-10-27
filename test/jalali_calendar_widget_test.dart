import 'package:table_calendar/table_calendar.dart';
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

  testWidgets('RTL Jalali calendar days and weekdays flow from right to left', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // 1403/01/01 is Wednesday. Saturday is start of week.
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: FlexibleDatePicker(
              selectedDate: DateTime(2024, 3, 20),
              onDateChanged: (_) {},
              isJalali: true,
              outsideDaysVisible: false,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    // Weekdays row: Saturday ('ش') should be to the right of Sunday ('ی')
    final satHeader = tester.getCenter(find.text('ش'));
    final sunHeader = tester.getCenter(find.text('ی'));
    expect(satHeader.dx, greaterThan(sunHeader.dx),
        reason: 'In RTL, Saturday header must be on the right of Sunday header');

    // Friday ('ج') is the last day of week and should be on the far left
    final friHeader = tester.getCenter(find.text('ج'));
    expect(sunHeader.dx, greaterThan(friHeader.dx),
        reason: 'In RTL, Sunday header must be on the right of Friday header');

    // In 1403/01, Wednesday is day 1 ('۱') and Thursday is day 2 ('۲')
    final day1 = tester.getCenter(find.text('۱'));
    final day2 = tester.getCenter(find.text('۲'));
    expect(day1.dx, greaterThan(day2.dx),
        reason: 'In RTL, day 1 must be on the right of day 2');
  });

  testWidgets('event dots render in week view and on selected day in Jalali mode', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 580));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final selected = DateTime(2024, 3, 20); // 1 Farvardin 1403
    final events = [
      CalendarEvent(
        title: 'Event 1',
        startTime: DateTime(2024, 3, 20, 10),
      ),
      CalendarEvent(
        title: 'Event 2',
        startTime: DateTime(2024, 3, 21, 11), // 2 Farvardin 1403
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FlexibleDatePicker(
            selectedDate: selected,
            onDateChanged: (_) {},
            isJalali: true,
            calendarView: CalendarFormat.week,
            events: events,
            dotColor: Colors.pink,
            selectedContainerColor: Colors.pink,
            selectedDotColor: Colors.white,
          ),
        ),
      ),
    );
    await tester.pump();

    // Check containers that represent dots (dotSize 5x5)
    final dotContainers = tester.widgetList<Container>(find.byType(Container)).where((c) {
      final dec = c.decoration;
      if (dec is BoxDecoration) {
        return c.constraints?.maxWidth == 5.0 || (dec.shape == BoxShape.circle && dec.color != null);
      }
      return false;
    }).toList();

    // Dots should be present in week view
    expect(dotContainers.isNotEmpty, isTrue,
        reason: 'Event dots must be rendered in week view');

    // Selected day dots should be white (not pink on pink)
    final whiteDots = dotContainers.where((c) {
      final dec = c.decoration as BoxDecoration?;
      return dec?.color == Colors.white;
    }).toList();
    expect(whiteDots.isNotEmpty, isTrue,
        reason: 'Selected day dots should have white color for visibility');

    expect(tester.takeException(), isNull);
  });
}
