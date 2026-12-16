import '../entities/executive_notification.dart';

/// Contract for retrieving executive notifications.
abstract class NotificationsRepository {
  List<ExecutiveNotification> getNotifications();
}
