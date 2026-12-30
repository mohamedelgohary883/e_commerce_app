import 'package:e_commerce_app/features/notifications/data/notification_codec.dart';
import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('notification codec', () {
    test('round-trips notifications with read state and unicode copy', () {
      final List<AppNotification> source = <AppNotification>[
        AppNotification(
          id: 'n-2',
          title: 'Order SHP-20261230-1234 placed',
          body: 'Total \$259.00 · Cash on delivery — شكراً',
          createdAt: DateTime(2026, 12, 30, 12, 30),
        ),
        AppNotification(
          id: 'n-1',
          title: 'Order SHP-20261229-0001 placed',
          body: 'Total \$40.00 · Cash on delivery',
          createdAt: DateTime(2026, 12, 29, 8),
          read: true,
        ),
      ];

      final List<AppNotification> decoded = decodeNotifications(
        encodeNotifications(source),
      );

      expect(decoded, hasLength(2));
      expect(decoded[0].id, 'n-2');
      expect(decoded[0].title, 'Order SHP-20261230-1234 placed');
      expect(decoded[0].body, 'Total \$259.00 · Cash on delivery — شكراً');
      expect(decoded[0].createdAt, DateTime(2026, 12, 30, 12, 30));
      expect(decoded[0].read, isFalse);
      expect(decoded[1].id, 'n-1');
      expect(decoded[1].read, isTrue);
    });

    test('encodes and decodes an empty inbox', () {
      expect(decodeNotifications(encodeNotifications(const [])), isEmpty);
      expect(decodeNotifications(null), isEmpty);
      expect(decodeNotifications('   '), isEmpty);
    });

    test('falls back to empty for corrupt or invalid snapshots', () {
      expect(decodeNotifications('{bad json'), isEmpty);
      expect(decodeNotifications('[]'), isEmpty);
      expect(decodeNotifications('{"version":2,"notifications":[]}'), isEmpty);
      expect(
        decodeNotifications('{"version":1,"notifications":"nope"}'),
        isEmpty,
      );
      expect(
        decodeNotifications('{"version":1,"notifications":[{"id":"n-1"}]}'),
        isEmpty,
      );
      const String badDate =
          '{"version":1,"notifications":[{"id":"n-1","title":"T",'
          '"body":"B","createdAt":"nope","read":false}]}';
      expect(decodeNotifications(badDate), isEmpty);
      const String badRead =
          '{"version":1,"notifications":[{"id":"n-1","title":"T",'
          '"body":"B","createdAt":"2026-12-30T12:00:00.000","read":"no"}]}';
      expect(decodeNotifications(badRead), isEmpty);
    });

    test('rejects an entry mixed with a valid one', () {
      const String mixed =
          '{"version":1,"notifications":['
          '{"id":"n-1","title":"T","body":"B",'
          '"createdAt":"2026-12-30T12:00:00.000","read":false},'
          '{"id":"","title":"T","body":"B",'
          '"createdAt":"2026-12-30T12:00:00.000","read":false}]}';
      expect(decodeNotifications(mixed), isEmpty);
    });
  });
}
