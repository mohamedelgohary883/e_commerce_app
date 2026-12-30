/// Builds a readable timestamp-based order code: SHP-YYYYMMDD-XXXX.
String buildOrderCode(DateTime at) {
  final String year = at.year.toString().padLeft(4, '0');
  final String month = at.month.toString().padLeft(2, '0');
  final String day = at.day.toString().padLeft(2, '0');
  final String suffix = (at.millisecondsSinceEpoch % 10000).toString().padLeft(
    4,
    '0',
  );
  return 'SHP-$year$month$day-$suffix';
}
