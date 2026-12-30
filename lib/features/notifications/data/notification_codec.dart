import 'dart:convert';

import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';

const int _notificationSnapshotVersion = 1;

String encodeNotifications(List<AppNotification> notifications) {
  return jsonEncode(<String, dynamic>{
    'version': _notificationSnapshotVersion,
    'notifications': <Map<String, dynamic>>[
      for (final AppNotification notification in notifications)
        <String, dynamic>{
          'id': notification.id,
          'title': notification.title,
          'body': notification.body,
          'createdAt': notification.createdAt.toIso8601String(),
          'read': notification.read,
        },
    ],
  });
}

List<AppNotification> decodeNotifications(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const <AppNotification>[];
  try {
    final dynamic decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) return const <AppNotification>[];
    if (decoded['version'] != _notificationSnapshotVersion) {
      return const <AppNotification>[];
    }
    final dynamic rawList = decoded['notifications'];
    if (rawList is! List) return const <AppNotification>[];
    final List<AppNotification> notifications = <AppNotification>[];
    for (final dynamic item in rawList) {
      final AppNotification? parsed = _decodeNotification(item);
      if (parsed == null) return const <AppNotification>[];
      notifications.add(parsed);
    }
    return notifications;
  } catch (_) {
    return const <AppNotification>[];
  }
}

AppNotification? _decodeNotification(dynamic raw) {
  if (raw is! Map<String, dynamic>) return null;
  final dynamic id = raw['id'];
  final dynamic title = raw['title'];
  final dynamic body = raw['body'];
  final dynamic createdAtRaw = raw['createdAt'];
  final dynamic read = raw['read'];
  if (id is! String || id.trim().isEmpty) return null;
  if (title is! String || title.trim().isEmpty) return null;
  if (body is! String || body.trim().isEmpty) return null;
  if (createdAtRaw is! String) return null;
  final DateTime? createdAt = DateTime.tryParse(createdAtRaw);
  if (createdAt == null) return null;
  if (read is! bool) return null;
  return AppNotification(
    id: id.trim(),
    title: title.trim(),
    body: body.trim(),
    createdAt: createdAt,
    read: read,
  );
}
