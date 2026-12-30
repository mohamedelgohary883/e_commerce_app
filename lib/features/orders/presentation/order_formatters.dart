const List<String> _months = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats an order timestamp as e.g. "30 Dec 2026 · 6:45 PM".
String formatOrderDate(DateTime value) {
  final int hour12 = value.hour % 12 == 0 ? 12 : value.hour % 12;
  final String minute = value.minute.toString().padLeft(2, '0');
  final String period = value.hour >= 12 ? 'PM' : 'AM';
  return '${value.day} ${_months[value.month - 1]} ${value.year}'
      ' · $hour12:$minute $period';
}

String formatMoney(double amount) => '\$${amount.toStringAsFixed(2)}';
