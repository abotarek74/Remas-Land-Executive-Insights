import 'package:remas_land_executive_insights/features/profile/domain/entities/executive_profile.dart';

/// Provides illustrative sample executive profile data matching the Stitch preview.
class ProfileSampleDataSource {
  const ProfileSampleDataSource();

  ExecutiveProfile getSampleProfile() {
    return const ExecutiveProfile(
      initials: 'AS',
      email: 'ceo@remasland.com',
      executiveId: 'EXEC-001',
      executivePerformanceAlerts: true,
      underperformingBranchAlerts: true,
      biometricLockEnabled: true,
    );
  }
}
