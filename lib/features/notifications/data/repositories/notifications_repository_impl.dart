import '../../domain/entities/executive_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_sample_datasource.dart';

/// Implementation of [NotificationsRepository] backed by sample executive data.
class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._dataSource);

  final NotificationsSampleDataSource _dataSource;

  @override
  List<ExecutiveNotification> getNotifications() {
    return _dataSource.getSampleNotifications();
  }
}
