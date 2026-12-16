/// Executive profile identity and local preference model.
class ExecutiveProfile {
  const ExecutiveProfile({
    required this.initials,
    required this.email,
    required this.executiveId,
    required this.executivePerformanceAlerts,
    required this.underperformingBranchAlerts,
    required this.biometricLockEnabled,
  });

  final String initials;
  final String email;
  final String executiveId;
  final bool executivePerformanceAlerts;
  final bool underperformingBranchAlerts;
  final bool biometricLockEnabled;

  ExecutiveProfile copyWith({
    bool? executivePerformanceAlerts,
    bool? underperformingBranchAlerts,
    bool? biometricLockEnabled,
  }) {
    return ExecutiveProfile(
      initials: initials,
      email: email,
      executiveId: executiveId,
      executivePerformanceAlerts:
          executivePerformanceAlerts ?? this.executivePerformanceAlerts,
      underperformingBranchAlerts:
          underperformingBranchAlerts ?? this.underperformingBranchAlerts,
      biometricLockEnabled: biometricLockEnabled ?? this.biometricLockEnabled,
    );
  }
}
