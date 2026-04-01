import 'package:flutter/material.dart';
import '../../../../domain/entities/notification_item.dart';
import '../../../../core/theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate some mock notifications
    final _notifications = [
      NotificationItem(
        id: '1',
        title: 'New message from Agent',
        message: 'John Doe sent you a message regarding the Beverly Hills property.',
        time: DateTime.now().subtract(const Duration(minutes: 5)),
        type: NotificationType.message,
        isRead: false,
      ),
      NotificationItem(
        id: '2',
        title: 'Booking Confirmed!',
        message: 'Your visit to 123 Main St has been confirmed for tomorrow at 10 AM.',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        type: NotificationType.booking,
        isRead: false,
      ),
      NotificationItem(
        id: '3',
        title: 'Price Drop Alert',
        message: 'A property in your favorites just dropped in price by \$20,000.',
        time: DateTime.now().subtract(const Duration(hours: 24)),
        type: NotificationType.alert,
        isRead: true,
      ),
      NotificationItem(
        id: '4',
        title: 'Welcome to PropMarket',
        message: 'Thank you for joining! Complete your profile to get the best recommendations.',
        time: DateTime.now().subtract(const Duration(days: 2)),
        type: NotificationType.system,
        isRead: true,
      ),
    ];

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'You have no notifications',
                style: AppTheme.bodyLarge,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppTheme.paddingMedium),
              itemCount: _notifications.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return _buildNotificationTile(notification);
              },
            ),
    );
  }

  Widget _buildNotificationTile(NotificationItem notification) {
    IconData iconData;
    Color iconColor;

    switch (notification.type) {
      case NotificationType.booking:
        iconData = Icons.calendar_month;
        iconColor = AppTheme.secondaryColor;
        break;
      case NotificationType.message:
        iconData = Icons.message;
        iconColor = AppTheme.primaryColor;
        break;
      case NotificationType.alert:
        iconData = Icons.notifications_active;
        iconColor = AppTheme.accentColor;
        break;
      case NotificationType.system:
        iconData = Icons.info;
        iconColor = AppTheme.textSecondary;
        break;
    }

    final isRead = notification.isRead;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isRead ? Colors.white : AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isRead ? AppTheme.borderColor : AppTheme.primaryColor.withOpacity(0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: isRead ? FontWeight.w600 : FontWeight.w800,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification.message,
                  style: TextStyle(
                    fontSize: 14,
                    color: isRead ? AppTheme.textSecondary : AppTheme.textPrimary.withOpacity(0.8),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatTime(notification.time),
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}
