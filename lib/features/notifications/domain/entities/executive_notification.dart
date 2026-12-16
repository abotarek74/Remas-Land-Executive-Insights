/// Categories available in the Notifications Center filter strip.
enum NotificationCategory {
  all,
  important,
  financial,
  sales,
  branches,
  system,
}

/// Visual badge and icon tone for an executive notification card.
enum NotificationBadgeTone {
  highPriority,
  alert,
  category,
  system,
}

/// Represents a single executive notification in the Notifications Center.
class ExecutiveNotification {
  const ExecutiveNotification({
    required this.id,
    required this.category,
    required this.isImportant,
    required this.isUnread,
    required this.hasReportLink,
    required this.badgeTone,
  });

  final String id;
  final NotificationCategory category;
  final bool isImportant;
  final bool isUnread;
  final bool hasReportLink;
  final NotificationBadgeTone badgeTone;

  ExecutiveNotification copyWith({
    String? id,
    NotificationCategory? category,
    bool? isImportant,
    bool? isUnread,
    bool? hasReportLink,
    NotificationBadgeTone? badgeTone,
  }) {
    return ExecutiveNotification(
      id: id ?? this.id,
      category: category ?? this.category,
      isImportant: isImportant ?? this.isImportant,
      isUnread: isUnread ?? this.isUnread,
      hasReportLink: hasReportLink ?? this.hasReportLink,
      badgeTone: badgeTone ?? this.badgeTone,
    );
  }
}
