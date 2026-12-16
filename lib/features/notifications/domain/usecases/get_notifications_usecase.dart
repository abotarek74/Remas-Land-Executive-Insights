import '../entities/executive_notification.dart';
import '../repositories/notifications_repository.dart';

/// Retrieves the list of executive notifications from the repository.
class GetNotificationsUseCase {
  const GetNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  List<ExecutiveNotification> call() => _repository.getNotifications();
}
