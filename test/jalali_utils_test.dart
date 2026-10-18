import 'package:calendar_planner_view/calendar_planner_view.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('JalaliUtils conversion', () {
    test('converts known Gregorian dates to Jalali', () {
      expect(JalaliUtils.toJalali(2024, 3, 20), (1403, 1, 1));
      expect(JalaliUtils.toJalali(2000, 1, 1), (1378, 10, 11));
      expect(JalaliUtils.fromDate(DateTime(2024, 3, 20)), (1403, 1, 1));
    });

    test('converts known Jalali dates to Gregorian', () {
      expect(JalaliUtils.toGregorian(1403, 1, 1), (2024, 3, 20));
      expect(JalaliUtils.toGregorian(1378, 10, 11), (2000, 1, 1));
      expect(
        JalaliUtils.gregorian(1403, 1, 1),
        DateTime(2024, 3, 20),
      );
    });

    test('round-trips across five decades', () {
      var date = DateTime(1990, 1, 1);
      while (date.isBefore(DateTime(2040, 1, 1))) {
        final j = JalaliUtils.fromDate(date);
        final back = JalaliUtils.gregorian(j.$1, j.$2, j.$3);
        expect(
          back,
          DateTime(date.year, date.month, date.day),
          reason: 'Round-trip failed for $date -> $j',
        );
        date = date.add(const Duration(days: 7));
      }
    });
  });

  group('JalaliUtils month lengths', () {
    test('first six months have 31 days', () {
      for (var m = 1; m <= 6; m++) {
        expect(JalaliUtils.monthLength(1403, m), 31);
      }
    });

    test('months 7-11 have 30 days', () {
      for (var m = 7; m <= 11; m++) {
        expect(JalaliUtils.monthLength(1403, m), 30);
      }
    });

    test('esfand has 30 days in leap years and 29 otherwise', () {
      expect(JalaliUtils.monthLength(1403, 12), 30);
      expect(JalaliUtils.monthLength(1402, 12), 29);
      expect(JalaliUtils.monthLength(1399, 12), 30);
      expect(JalaliUtils.monthLength(1400, 12), 29);
    });
  });

  group('JalaliUtils formatting', () {
    test('converts Latin digits to Persian digits', () {
      expect(JalaliUtils.toPersianDigits(1403), '۱۴۰۳');
      expect(JalaliUtils.toPersianDigits('12:45'), '۱۲:۴۵');
    });

    test('exposes Persian month and weekday names', () {
      expect(JalaliUtils.monthNames.first, 'فروردین');
      expect(JalaliUtils.monthNames.last, 'اسفند');
      expect(JalaliUtils.monthNames.length, 12);
      expect(JalaliUtils.weekdays.length, 7);
      expect(JalaliUtils.weekdays.first, 'د');
      expect(JalaliUtils.weekdays.last, 'ی');
    });
  });
}
