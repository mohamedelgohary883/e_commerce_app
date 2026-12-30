import 'package:e_commerce_app/features/notifications/presentation/notification_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatRelativeTime', () {
    final DateTime now = DateTime(2026, 12, 30, 12);

    test('formats recent, minute, hour, and day ranges', () {
      expect(
        formatRelativeTime(now.add(const Duration(minutes: 5)), now: now),
        'Just now',
      );
      expect(formatRelativeTime(now, now: now), 'Just now');
      expect(
        formatRelativeTime(now.subtract(const Duration(seconds: 59)), now: now),
        'Just now',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(minutes: 1)), now: now),
        '1 min ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(minutes: 5)), now: now),
        '5 mins ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(hours: 1)), now: now),
        '1 hour ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(hours: 5)), now: now),
        '5 hours ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(days: 1)), now: now),
        '1 day ago',
      );
      expect(
        formatRelativeTime(now.subtract(const Duration(days: 3)), now: now),
        '3 days ago',
      );
    });
  });
}
