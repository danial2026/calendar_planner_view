import 'package:flutter/material.dart';
import 'package:calendar_planner_view/calendar_planner_view.dart';
import '../mock_events.dart';

/// A demo showcasing the Jalali (Solar Hijri) calendar with a Farsi UI.
///
/// Features:
/// - `isJalali: true` renders a real Jalali month grid (correct month
///   lengths and leap years), pages by Jalali months and shows Persian
///   month titles with Persian digits
/// - Persian month/weekday names are used by default in Jalali mode
///   (JalaliUtils.monthNames / JalaliUtils.weekdays)
/// - Right-to-left (RTL) layout with Persian UI labels
/// - Persian digits for time labels and event times via [JalaliUtils]
/// - Localized event details dialog (نمایش جزئیات رویداد)
class CustomPersianEventsDemo extends StatefulWidget {
  const CustomPersianEventsDemo({super.key});

  @override
  State<CustomPersianEventsDemo> createState() =>
      _CustomPersianEventsDemoState();
}

class _CustomPersianEventsDemoState extends State<CustomPersianEventsDemo> {
  /// Formats a time-of-day string with Persian digits (e.g. ۰۹:۳۰).
  static String _faTime(DateTime time) => JalaliUtils.toPersianDigits(
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}',
      );

  /// Shows event details in a Persian dialog.
  void _onEventTap(BuildContext context, CalendarEvent event) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: event.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                event.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  '${_faTime(event.startTime)} تا ${_faTime(event.endTime)}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            if (event.description != null) ...[
              const SizedBox(height: 12),
              Text(
                event.description!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'بستن',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    // Simulate loading delay
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _loading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('نمایش تقویم فارسی (شمسی)'),
        ),
        body: CalendarPlannerView(
          events: _loading ? [] : mockEvents,
          onEventTap: (event) => _onEventTap(context, event),
          datePickerPosition: DatePickerPosition.top,
          startHour: 8,
          endHour: 20,
          isJalali: true,
          showDayTitle: false,
          enableViewToggle: true,
          calendarTitle: 'تقویم',
          initialView: CalendarViewType.week,
          modalTitle: 'انتخاب تاریخ',
          dropdownLabel: 'انتخاب کنید',
          dropdownAllLabel: 'همه',
          monthLabelText: 'ماه',
          weekLabelText: 'هفته',
          todayLabel: 'امروز',
          tomorrowLabel: 'فردا',
          yesterdayLabel: 'دیروز',
          noEventsLabel: 'رویدادی ثبت نشده است',
          dotColor: Colors.teal,
          dotSize: 5.0,
          showColumnHeadersInDropdownAllOption: true,
          toggleColorBackground: Colors.teal,
          showCurrentTimeIndicator: true,
          toggleColor: Colors.black87,
          calendarBackgroundColor: Colors.transparent,
          todayContainerColor: Colors.teal.withAlpha(15),
          selectedContainerColor: Colors.pink.withAlpha(70),
          timeLabelWidth: 55,
          timeLabelType: TimeLabelType.hourAndHalf,
          modalTitleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.teal,
                fontWeight: FontWeight.bold,
              ),
          modalTodayButtonTextStyle: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(
                color: Colors.teal,
                fontWeight: FontWeight.w600,
              ),
          calendarTitleStyle: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(
                color: Colors.teal,
                fontWeight: FontWeight.w800,
              ),
          dayTitleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
          timeLabelBuilder: _faTime,
          dayNumberStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.black87,
              ),
          weekdayLabelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
          monthLabelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
          titleTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
          timeTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[700],
              ),
          timeLabelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[700],
              ),
          columnTitleStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.teal,
                fontWeight: FontWeight.w600,
              ),
          modalShowCloseButton: false,
          modalBackgroundColor: Colors.white,
          dropdownBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.teal.withAlpha(30)),
          ),
          dropdownPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          columns: const [
            (id: 'work', title: 'کاری'),
            (id: 'personal', title: 'شخصی'),
            (id: 'meetings', title: 'جلسات'),
          ],
          columnLabelType: ColumnLabelType.dropdown,
          loadingBuilder: (context) => const Center(
            child: CircularProgressIndicator(color: Colors.teal),
          ),
          scrollController: scrollController,
          isLoading: _loading,
          loadingOverlayColor: Colors.black12,
        ),
      ),
    );
  }
}
