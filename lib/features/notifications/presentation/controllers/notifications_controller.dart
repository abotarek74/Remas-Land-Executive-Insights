import 'package:material_ui/material_ui.dart';

import '../../data/datasources/notifications_sample_datasource.dart';
import '../../data/repositories/notifications_repository_impl.dart';
import '../../domain/entities/executive_notification.dart';
import '../../domain/usecases/get_notifications_usecase.dart';

/// Manages the filter category and read/unread state of executive notifications.
class NotificationsController extends ChangeNotifier {
  NotificationsController({
    GetNotificationsUseCase? getNotificationsUseCase,
  }) : _getNotificationsUseCase = getNotificationsUseCase ??
            const GetNotificationsUseCase(
              NotificationsRepositoryImpl(NotificationsSampleDataSource()),
            ) {
    _notifications = _getNotificationsUseCase();
  }

  final GetNotificationsUseCase _getNotificationsUseCase;

  late List<ExecutiveNotification> _notifications;
  NotificationCategory _selectedCategory = NotificationCategory.all;

  NotificationCategory get selectedCategory => _selectedCategory;

  List<ExecutiveNotification> get allNotifications =>
      List.unmodifiable(_notifications);

  int get unreadCount =>
      _notifications.where((item) => item.isUnread).length;

  List<ExecutiveNotification> get filteredNotifications {
    return switch (_selectedCategory) {
      NotificationCategory.all => List.unmodifiable(_notifications),
      NotificationCategory.important => List.unmodifiable(
          _notifications.where((item) => item.isImportant),
        ),
      NotificationCategory.financial ||
      NotificationCategory.sales ||
      NotificationCategory.branches ||
      NotificationCategory.system =>
        List.unmodifiable(
          _notifications.where((item) => item.category == _selectedCategory),
        ),
    };
  }

  void selectCategory(NotificationCategory category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void markAsRead(String id) {
    var updated = false;
    _notifications = _notifications.map((item) {
      if (item.id == id && item.isUnread) {
        updated = true;
        return item.copyWith(isUnread: false);
      }
      return item;
    }).toList();

    if (updated) {
      notifyListeners();
    }
  }

  void markAllAsRead() {
    var hasUnread = false;
    _notifications = _notifications.map((item) {
      if (item.isUnread) {
        hasUnread = true;
        return item.copyWith(isUnread: false);
      }
      return item;
    }).toList();

    if (hasUnread) {
      notifyListeners();
    }
  }
}
