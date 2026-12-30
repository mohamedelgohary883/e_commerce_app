import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/notifications/data/notification_codec.dart';
import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/screens/notifications_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_local_storage.dart';

void main() {
  testWidgets('shows local notifications and marks unread as read on tap', (
    WidgetTester tester,
  ) async {
    final DateTime now = DateTime.now();
    final FakeLocalStorageService storage = FakeLocalStorageService(
      notificationsSnapshot: encodeNotifications(<AppNotification>[
        AppNotification(
          id: 'n-1',
          title: 'Order SHP-20261230-1234 placed',
          body: 'Total \$259.00 · Cash on delivery',
          createdAt: now.subtract(const Duration(minutes: 5)),
        ),
        AppNotification(
          id: 'n-2',
          title: 'Order SHP-20261229-0001 placed',
          body: 'Total \$40.00 · Cash on delivery',
          createdAt: now.subtract(const Duration(days: 2)),
          read: true,
        ),
      ]),
    );
    final NotificationsCubit cubit = NotificationsCubit(storage);
    addTearDown(cubit.close);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider<NotificationsCubit>.value(
          value: cubit,
          child: const NotificationsView(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Order SHP-20261230-1234 placed'), findsOneWidget);
    expect(find.text('Total \$259.00 · Cash on delivery'), findsOneWidget);
    expect(find.text('5 mins ago'), findsOneWidget);
    expect(find.text('2 days ago'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('notification-unread-n-1')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('notification-unread-n-2')),
      findsNothing,
    );

    await tester.tap(find.text('Order SHP-20261230-1234 placed'));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey<String>('notification-unread-n-1')),
      findsNothing,
    );
    expect(cubit.state.unreadCount, 0);
    expect(storage.notificationWrites, 1);
    expect(
      decodeNotifications(storage.notificationsSnapshot).first.read,
      isTrue,
    );
  });

  testWidgets('shows honest empty state when no notifications exist', (
    WidgetTester tester,
  ) async {
    final NotificationsCubit cubit = NotificationsCubit(
      FakeLocalStorageService(),
    );
    addTearDown(cubit.close);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider<NotificationsCubit>.value(
          value: cubit,
          child: const NotificationsView(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No notifications yet'), findsOneWidget);
    expect(
      find.text('Order updates will appear here once you place an order.'),
      findsOneWidget,
    );
    expect(find.text('Browse products'), findsOneWidget);
    expect(find.text('Order SHP-20261230-1234 placed'), findsNothing);
  });
}
