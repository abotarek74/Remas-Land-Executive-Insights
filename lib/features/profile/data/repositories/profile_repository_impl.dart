import 'package:remas_land_executive_insights/features/profile/data/datasources/profile_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/profile/domain/entities/executive_profile.dart';
import 'package:remas_land_executive_insights/features/profile/domain/repositories/profile_repository.dart';

/// Repository implementation backed by illustrative sample data until a live API is connected.
class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._sampleDataSource);

  final ProfileSampleDataSource _sampleDataSource;

  @override
  ExecutiveProfile getExecutiveProfile() {
    return _sampleDataSource.getSampleProfile();
  }
}
