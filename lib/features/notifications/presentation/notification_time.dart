/// Short relative timestamp such as "Just now", "5 mins ago", or "2 days ago".
String formatRelativeTime(DateTime value, {DateTime? now}) {
  final Duration diff = (now ?? DateTime.now()).difference(value);
  if (diff.isNegative || diff.inMinutes < 1) return 'Just now';
  if (diff.inHours < 1) {
    final int minutes = diff.inMinutes;
    return '$minutes ${minutes == 1 ? 'min' : 'mins'} ago';
  }
  if (diff.inDays < 1) {
    final int hours = diff.inHours;
    return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
  }
  final int days = diff.inDays;
  return '$days ${days == 1 ? 'day' : 'days'} ago';
}
