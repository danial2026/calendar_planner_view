/// Jalali (Solar Hijri / Persian) calendar utilities.
///
/// Converted from the algorithms of the well known `jalaali-js` library so the
/// planner can render a *real* Jalali month grid (correct month lengths, leap
/// years and weekday alignment) instead of relabelling Gregorian months.
class JalaliUtils {
  JalaliUtils._();

  static int _div(int a, int b) => (a / b).truncate();
  static int _mod(int a, int b) => a - _div(a, b) * b;

  /// Persian month names, index 0 == فروردین.
  static const List<String> monthNames = [
    'فروردین',
    'اردیبهشت',
    'خرداد',
    'تیر',
    'مرداد',
    'شهریور',
    'مهر',
    'آبان',
    'آذر',
    'دی',
    'بهمن',
    'اسفند',
  ];

  /// Persian weekday labels indexed by [DateTime.weekday] (Monday = 1).
  static const List<String> weekdays = [
    'د',
    'س',
    'چ',
    'پ',
    'ج',
    'ش',
    'ی',
  ];

  static const String _faDigits = '۰۱۲۳۴۵۶۷۸۹';

  /// Converts Latin digits in [input] to Persian digits.
  static String toPersianDigits(Object input) => '$input'.replaceAllMapped(
        RegExp(r'[0-9]'),
        (m) => _faDigits[int.parse(m[0]!)],
      );

  static const List<int> _breaks = [
    -61,
    9,
    38,
    199,
    426,
    686,
    756,
    818,
    1111,
    1181,
    1210,
    1635,
    2060,
    2097,
    2192,
    2262,
    2324,
    2394,
    2456,
    3178,
  ];

  static ({int leap, int gy, int march}) _jalCal(int jy) {
    final bl = _breaks.length;
    final gy = jy + 621;
    var leapJ = -14;
    var jp = _breaks[0];
    var jump = 0;

    for (var i = 1; i < bl; i += 1) {
      final jm = _breaks[i];
      jump = jm - jp;
      if (jy < jm) break;
      leapJ = leapJ + _div(jump, 33) * 8 + _div(_mod(jump, 33), 4);
      jp = jm;
    }
    var n = jy - jp;

    leapJ = leapJ + _div(n, 33) * 8 + _div(_mod(n, 33) + 3, 4);
    if (_mod(jump, 33) == 4 && jump - n == 4) leapJ += 1;

    final leapG = _div(gy, 4) - _div((_div(gy, 100) + 1) * 3, 4) - 150;
    final march = 20 + leapJ - leapG;

    if (jump - n < 6) n = n - jump + _div(jump + 4, 33) * 33;
    var leap = _mod(_mod(n + 1, 33) - 1, 4);
    if (leap == -1) leap = 4;

    return (leap: leap, gy: gy, march: march);
  }

  static int _g2d(int gy, int gm, int gd) {
    var d = _div((gy + _div(gm - 8, 6) + 100100) * 1461, 4) +
        _div(153 * _mod(gm + 9, 12) + 2, 5) +
        gd -
        34840408;
    d = d - _div(_div(gy + 100100 + _div(gm - 8, 6), 100) * 3, 4) + 752;
    return d;
  }

  static ({int gy, int gm, int gd}) _d2g(int jdn) {
    var j = 4 * jdn + 139361631;
    j = j + _div(_div(4 * jdn + 183187720, 146097) * 3, 4) * 4 - 3908;
    final i = _div(_mod(j, 1461), 4) * 5 + 308;
    final gd = _div(_mod(i, 153), 5) + 1;
    final gm = _mod(_div(i, 153), 12) + 1;
    final gy = _div(j, 1461) - 100100 + _div(8 - gm, 6);
    return (gy: gy, gm: gm, gd: gd);
  }

  static int _j2d(int jy, int jm, int jd) {
    final r = _jalCal(jy);
    return _g2d(r.gy, 3, r.march) +
        (jm - 1) * 31 -
        _div(jm, 7) * (jm - 7) +
        jd -
        1;
  }

  /// Gregorian -> Jalali. Returns `(year, month, day)`.
  static (int, int, int) toJalali(int gy, int gm, int gd) {
    final jdn = _g2d(gy, gm, gd);
    final g = _d2g(jdn);
    var jy = g.gy - 621;
    final r = _jalCal(jy);
    final jdn1f = _g2d(g.gy, 3, r.march);
    var k = jdn - jdn1f;
    int jm;
    int jd;
    if (k >= 0) {
      if (k <= 185) {
        jm = 1 + _div(k, 31);
        jd = _mod(k, 31) + 1;
        return (jy, jm, jd);
      }
      k -= 186;
    } else {
      jy -= 1;
      k += 179;
      if (r.leap == 1) k += 1;
    }
    jm = 7 + _div(k, 30);
    jd = _mod(k, 30) + 1;
    return (jy, jm, jd);
  }

  /// Jalali -> Gregorian. Returns `(year, month, day)`.
  static (int, int, int) toGregorian(int jy, int jm, int jd) {
    final g = _d2g(_j2d(jy, jm, jd));
    return (g.gy, g.gm, g.gd);
  }

  /// Gregorian [DateTime] for the given Jalali date.
  static DateTime gregorian(int jy, int jm, int jd) {
    final g = toGregorian(jy, jm, jd);
    return DateTime(g.$1, g.$2, g.$3);
  }

  /// Jalali `(year, month, day)` for the given Gregorian [date].
  static (int, int, int) fromDate(DateTime date) =>
      toJalali(date.year, date.month, date.day);

  /// Number of days in the given Jalali month (handles leap years).
  static int monthLength(int jy, int jm) {
    final first = gregorian(jy, jm, 1);
    final next = jm == 12 ? gregorian(jy + 1, 1, 1) : gregorian(jy, jm + 1, 1);
    return next.difference(first).inDays;
  }
}
