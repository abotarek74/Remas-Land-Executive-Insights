/// Executive profile identity and local preference model.
class ExecutiveProfile {
  const ExecutiveProfile({
    required this.initials,
    required this.email,
    required this.executiveId,
    required this.executivePerformanceAlerts,
    required this.underperformingBranchAlerts,
    required this.biometricLockEnabled,
    this.displayName,
    this.roleTitle,
    this.avatarColorIndex = 0,
    this.avatarImagePath,
  });

  final String initials;
  final String email;
  final String executiveId;
  final bool executivePerformanceAlerts;
  final bool underperformingBranchAlerts;
  final bool biometricLockEnabled;
  final String? displayName;
  final String? roleTitle;
  final int avatarColorIndex;
  final String? avatarImagePath;

  ExecutiveProfile copyWith({
    String? initials,
    String? email,
    String? displayName,
    String? roleTitle,
    int? avatarColorIndex,
    String? avatarImagePath,
    bool clearAvatarImage = false,
    bool? executivePerformanceAlerts,
    bool? underperformingBranchAlerts,
    bool? biometricLockEnabled,
  }) {
    return ExecutiveProfile(
      initials: initials ?? this.initials,
      email: email ?? this.email,
      executiveId: executiveId,
      displayName: displayName ?? this.displayName,
      roleTitle: roleTitle ?? this.roleTitle,
      avatarColorIndex: avatarColorIndex ?? this.avatarColorIndex,
      avatarImagePath:
          clearAvatarImage ? null : (avatarImagePath ?? this.avatarImagePath),
      executivePerformanceAlerts:
          executivePerformanceAlerts ?? this.executivePerformanceAlerts,
      underperformingBranchAlerts:
          underperformingBranchAlerts ?? this.underperformingBranchAlerts,
      biometricLockEnabled: biometricLockEnabled ?? this.biometricLockEnabled,
    );
  }
}
