import 'package:e_commerce_app/features/notifications/data/notification_codec.dart';
import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_local_storage.dart';

void main() {
  test('adds unread notifications newest first with unique ids', () async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final NotificationsCubit cubit = NotificationsCubit(storage);
    addTearDown(cubit.close);

    final DateTime now = DateTime(2026, 12, 30, 12);
    await cubit.addNotification(
      title: 'Order SHP-1 placed',
      body: 'Total \$80.00 · Cash on delivery',
      now: now,
    );
    await cubit.addNotification(
      title: 'Order SHP-2 placed',
      body: 'Total \$20.00 · Cash on delivery',
      now: now,
    );

    expect(cubit.state.notifications, hasLength(2));
    expect(cubit.state.unreadCount, 2);
    expect(cubit.state.hasUnread, isTrue);
    expect(cubit.state.notifications[0].title, 'Order SHP-2 placed');
    expect(cubit.state.notifications[1].title, 'Order SHP-1 placed');
    expect(cubit.state.notifications.map((n) => n.id).toSet(), hasLength(2));
    expect(storage.notificationWrites, 2);
    expect(decodeNotifications(storage.notificationsSnapshot), hasLength(2));
  });

  test('restores persisted inbox and marks an entry read', () async {
    final String snapshot = encodeNotifications(<AppNotification>[
      AppNotification(
        id: 'n-1',
        title: 'Order SHP-1 placed',
        body: 'Total \$80.00 · Cash on delivery',
        createdAt: DateTime(2026, 12, 30, 12),
      ),
      AppNotification(
        id: 'n-2',
        title: 'Order SHP-2 placed',
        body: 'Total \$20.00 · Cash on delivery',
        createdAt: DateTime(2026, 12, 29, 12),
        read: true,
      ),
    ]);
    final FakeLocalStorageService storage = FakeLocalStorageService(
      notificationsSnapshot: snapshot,
    );
    final NotificationsCubit cubit = NotificationsCubit(storage);
    addTearDown(cubit.close);

    expect(cubit.state.notifications, hasLength(2));
    expect(cubit.state.unreadCount, 1);

    await cubit.markAsRead('n-1');
    expect(cubit.state.unreadCount, 0);
    expect(cubit.state.hasUnread, isFalse);
    expect(cubit.state.notifications.every((n) => n.read), isTrue);
    expect(storage.notificationWrites, 1);
    expect(
      decodeNotifications(storage.notificationsSnapshot).every((n) => n.read),
      isTrue,
    );

    await cubit.markAsRead('n-1');
    await cubit.markAsRead('missing');
    expect(storage.notificationWrites, 1);
  });

  test('ignores corrupt stored snapshots', () {
    final NotificationsCubit cubit = NotificationsCubit(
      FakeLocalStorageService(notificationsSnapshot: '{bad json'),
    );
    addTearDown(cubit.close);

    expect(cubit.state.isEmpty, isTrue);
    expect(cubit.state.unreadCount, 0);
    expect(cubit.state.hasUnread, isFalse);
  });
}
