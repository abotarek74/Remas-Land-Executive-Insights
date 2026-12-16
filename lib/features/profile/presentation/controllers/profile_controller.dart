import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/profile/domain/entities/executive_profile.dart';
import 'package:remas_land_executive_insights/features/profile/domain/repositories/profile_repository.dart';

/// Manages local UI preference toggles on the Profile & Settings screen.
class ProfileController extends ChangeNotifier {
  ProfileController({required this.repository})
      : _profile = repository.getExecutiveProfile();

  final ProfileRepository repository;
  ExecutiveProfile _profile;

  ExecutiveProfile get profile => _profile;

  void setExecutivePerformanceAlerts(bool value) {
    if (_profile.executivePerformanceAlerts == value) {
      return;
    }
    _profile = _profile.copyWith(executivePerformanceAlerts: value);
    notifyListeners();
  }

  void setUnderperformingBranchAlerts(bool value) {
    if (_profile.underperformingBranchAlerts == value) {
      return;
    }
    _profile = _profile.copyWith(underperformingBranchAlerts: value);
    notifyListeners();
  }

  void setBiometricLockEnabled(bool value) {
    if (_profile.biometricLockEnabled == value) {
      return;
    }
    _profile = _profile.copyWith(biometricLockEnabled: value);
    notifyListeners();
  }

  void updateIdentity({
    required String displayName,
    required String roleTitle,
    required String email,
    required String initials,
    required int avatarColorIndex,
  }) {
    _profile = _profile.copyWith(
      displayName: displayName.trim(),
      roleTitle: roleTitle.trim(),
      email: email.trim(),
      initials: initials.trim().toUpperCase(),
      avatarColorIndex: avatarColorIndex,
    );
    notifyListeners();
  }

  void updateAvatarImage(String? path) {
    _profile = path == null
        ? _profile.copyWith(clearAvatarImage: true)
        : _profile.copyWith(avatarImagePath: path);
    notifyListeners();
  }
}
