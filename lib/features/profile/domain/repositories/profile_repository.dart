import 'package:remas_land_executive_insights/features/profile/domain/entities/executive_profile.dart';

/// Domain contract for reading executive profile and settings preferences.
abstract interface class ProfileRepository {
  ExecutiveProfile getExecutiveProfile();
}
