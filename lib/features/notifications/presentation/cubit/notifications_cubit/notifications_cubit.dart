import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/features/notifications/data/notification_codec.dart';
import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notifications_state.dart';

/// Local in-app notifications inbox persisted per device.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._storage) : super(const NotificationsState()) {
    _restore();
  }

  final LocalStorageService _storage;

  void _restore() {
    final List<AppNotification> restored = decodeNotifications(
      _storage.getNotificationsSnapshot(),
    );
    if (restored.isEmpty) return;
    emit(
      NotificationsState(
        notifications: List<AppNotification>.unmodifiable(restored),
      ),
    );
  }

  Future<void> addNotification({
    required String title,
    required String body,
    DateTime? now,
  }) async {
    final DateTime timestamp = now ?? DateTime.now();
    final AppNotification notification = AppNotification(
      id: _uniqueId(timestamp),
      title: title,
      body: body,
      createdAt: timestamp,
    );
    final List<AppNotification> next = <AppNotification>[
      notification,
      ...state.notifications,
    ];
    await _commit(next);
  }

  Future<void> markAsRead(String id) async {
    if (!state.notifications.any((n) => n.id == id && !n.read)) return;
    final List<AppNotification> next = <AppNotification>[
      for (final AppNotification n in state.notifications)
        if (n.id == id) n.copyWith(read: true) else n,
    ];
    await _commit(next);
  }

  Future<void> _commit(List<AppNotification> next) async {
    emit(
      NotificationsState(
        notifications: List<AppNotification>.unmodifiable(next),
      ),
    );
    try {
      await _storage.setNotificationsSnapshot(encodeNotifications(next));
    } catch (_) {
      // Keep the in-memory notification visible if the local write fails.
    }
  }

  String _uniqueId(DateTime timestamp) {
    String candidate = 'n-${timestamp.microsecondsSinceEpoch}';
    int suffix = 1;
    while (state.notifications.any((n) => n.id == candidate)) {
      candidate = 'n-${timestamp.microsecondsSinceEpoch}-${suffix++}';
    }
    return candidate;
  }
}
