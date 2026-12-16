import '../../domain/entities/executive_notification.dart';

/// Provides illustrative sample notifications matching the Stitch design.
class NotificationsSampleDataSource {
  const NotificationsSampleDataSource();

  List<ExecutiveNotification> getSampleNotifications() {
    return const [
      ExecutiveNotification(
        id: 'notif1',
        category: NotificationCategory.sales,
        isImportant: true,
        isUnread: true,
        hasReportLink: false,
        badgeTone: NotificationBadgeTone.highPriority,
      ),
      ExecutiveNotification(
        id: 'notif2',
        category: NotificationCategory.financial,
        isImportant: true,
        isUnread: true,
        hasReportLink: false,
        badgeTone: NotificationBadgeTone.category,
      ),
      ExecutiveNotification(
        id: 'notif3',
        category: NotificationCategory.branches,
        isImportant: true,
        isUnread: true,
        hasReportLink: false,
        badgeTone: NotificationBadgeTone.alert,
      ),
      ExecutiveNotification(
        id: 'notif4',
        category: NotificationCategory.financial,
        isImportant: false,
        isUnread: false,
        hasReportLink: true,
        badgeTone: NotificationBadgeTone.category,
      ),
      ExecutiveNotification(
        id: 'notif5',
        category: NotificationCategory.sales,
        isImportant: false,
        isUnread: false,
        hasReportLink: false,
        badgeTone: NotificationBadgeTone.category,
      ),
      ExecutiveNotification(
        id: 'notif6',
        category: NotificationCategory.system,
        isImportant: false,
        isUnread: false,
        hasReportLink: false,
        badgeTone: NotificationBadgeTone.system,
      ),
    ];
  }
}
