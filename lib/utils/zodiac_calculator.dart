/// Returns the zodiac sign name for the given [date].
String getZodiacSign(DateTime date) {
  final m = date.month;
  final d = date.day;

  if (_inRange(m, d, 3, 21, 4, 19)) return 'Aries';
  if (_inRange(m, d, 4, 20, 5, 20)) return 'Taurus';
  if (_inRange(m, d, 5, 21, 6, 20)) return 'Gemini';
  if (_inRange(m, d, 6, 21, 7, 22)) return 'Cancer';
  if (_inRange(m, d, 7, 23, 8, 22)) return 'Leo';
  if (_inRange(m, d, 8, 23, 9, 22)) return 'Virgo';
  if (_inRange(m, d, 9, 23, 10, 22)) return 'Libra';
  if (_inRange(m, d, 10, 23, 11, 21)) return 'Scorpio';
  if (_inRange(m, d, 11, 22, 12, 21)) return 'Sagittarius';
  if (_inRange(m, d, 12, 22, 1, 19)) return 'Capricorn';
  if (_inRange(m, d, 1, 20, 2, 18)) return 'Aquarius';
  return 'Pisces';
}

bool _inRange(
  int m,
  int d,
  int sm,
  int sd,
  int em,
  int ed,
) {
  final v = DateTime(2000, m, d);
  final start = DateTime(2000, sm, sd);
  final end = DateTime(2000, em, ed);
  if (end.isAfter(start)) {
    return (v.isAfter(start) || _same(v, start)) &&
        (v.isBefore(end) || _same(v, end));
  } else {
    // Wrap new year (e.g. Capricorn)
    return v.isAfter(start) ||
        _same(v, start) ||
        v.isBefore(end) ||
        _same(v, end);
  }
}

bool _same(DateTime a, DateTime b) =>
    a.month == b.month && a.day == b.day;

