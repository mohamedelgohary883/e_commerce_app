part of 'notifications_cubit.dart';

class NotificationsState {
  const NotificationsState({this.notifications = const <AppNotification>[]});

  /// Local notifications, newest first.
  final List<AppNotification> notifications;

  bool get isEmpty => notifications.isEmpty;

  int get unreadCount {
    int count = 0;
    for (final AppNotification notification in notifications) {
      if (!notification.read) count++;
    }
    return count;
  }

  bool get hasUnread => unreadCount > 0;
}
