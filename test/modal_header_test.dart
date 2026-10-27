import "package:calendar_planner_view/calendar_planner_view.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";

void main() {
  testWidgets("modal header logo and today button have matching default icon size and text style", (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CalendarPlannerView(
            events: const [],
            modalTitle: "Select Date",
            todayLabel: "Today",
            isJalali: true,
          ),
        ),
      ),
    );
    await tester.pump();

    // Tap calendar button to open modal dialog
    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();

    final titleIconFinder = find.byIcon(Icons.calendar_month);
    final todayIconFinder = find.byIcon(Icons.today);

    expect(titleIconFinder, findsOneWidget);
    expect(todayIconFinder, findsOneWidget);

    final titleIcon = tester.widget<Icon>(titleIconFinder);
    final todayIcon = tester.widget<Icon>(todayIconFinder);

    expect(titleIcon.size, 18.0);
    expect(todayIcon.size, 18.0);

    final titleTextFinder = find.text("Select Date");
    final todayTextFinder = find.text("Today");

    expect(titleTextFinder, findsOneWidget);
    expect(todayTextFinder, findsOneWidget);

    final titleText = tester.widget<Text>(titleTextFinder);
    final todayText = tester.widget<Text>(todayTextFinder);

    // Both fallback to titleMedium (fontSize: 16)
    expect(titleText.style?.fontSize, 16.0);
    expect(todayText.style?.fontSize, 16.0);
  });

  testWidgets("modal header respects custom modalIconSize, custom icons and matching font sizes", (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(800, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const testFontSize = 16.0;
    const testIconSize = 22.0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CalendarPlannerView(
            events: const [],
            modalTitle: "انتخاب تاریخ",
            todayLabel: "امروز",
            isJalali: true,
            modalIconSize: testIconSize,
            modalTitleIcon: Icons.date_range,
            modalTodayIcon: Icons.event,
            modalTitleStyle: const TextStyle(
              fontSize: testFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            modalTodayButtonTextStyle: const TextStyle(
              fontSize: testFontSize,
              fontWeight: FontWeight.w600,
              color: Colors.pink,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();

    final titleIconFinder = find.byIcon(Icons.date_range);
    final todayIconFinder = find.byIcon(Icons.event);

    expect(titleIconFinder, findsOneWidget);
    expect(todayIconFinder, findsOneWidget);

    final titleIcon = tester.widget<Icon>(titleIconFinder);
    final todayIcon = tester.widget<Icon>(todayIconFinder);

    expect(titleIcon.size, testIconSize);
    expect(todayIcon.size, testIconSize);

    final titleText = tester.widget<Text>(find.text("انتخاب تاریخ"));
    final todayText = tester.widget<Text>(find.text("امروز"));

    expect(titleText.style?.fontSize, testFontSize);
    expect(todayText.style?.fontSize, testFontSize);
  });
}
