import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:e_commerce_app/core/widgets/shopora_page_header.dart';
import 'package:e_commerce_app/features/notifications/domain/notification_model.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/widgets/notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Local in-app notifications inbox, newest first.
class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/settings_view');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.detailTopGap,
                AppSpacing.pageHorizontal,
                0,
              ),
              child: ShoporaPageHeader(
                title: 'Notifications',
                onBack: () => _goBack(context),
              ),
            ),
            Expanded(
              child: BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, state) {
                  if (state.isEmpty) {
                    return ShoporaEmptyState(
                      icon: Icons.notifications_none_rounded,
                      title: 'No notifications yet',
                      message:
                          'Order updates will appear here once you place an order.',
                      actionLabel: 'Browse products',
                      onAction: () => context.go('/home_view'),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      16,
                      AppSpacing.pageHorizontal,
                      AppSpacing.pageBottomGap,
                    ),
                    itemCount: state.notifications.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final AppNotification notification =
                          state.notifications[index];
                      return NotificationCard(
                        key: ValueKey<String>(notification.id),
                        notification: notification,
                        onTap: () => context
                            .read<NotificationsCubit>()
                            .markAsRead(notification.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
