import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/profile/domain/entities/executive_profile.dart';
import 'package:remas_land_executive_insights/features/profile/domain/repositories/profile_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages executive profile identity, avatar photo, and local preference toggles
/// with lightweight local persistence across navigation, refreshes, and restarts.
class ProfileController extends ChangeNotifier {
  ProfileController({
    required this.repository,
    bool loadPersisted = true,
  }) : _profile = repository.getExecutiveProfile() {
    if (loadPersisted) {
      _loadFromStorage();
    }
  }

  static const String _keyDisplayName = 'profile_display_name';
  static const String _keyRoleTitle = 'profile_role_title';
  static const String _keyEmail = 'profile_email';
  static const String _keyInitials = 'profile_initials';
  static const String _keyAvatarPath = 'profile_avatar_path';

  final ProfileRepository repository;
  ExecutiveProfile _profile;
  bool _isDisposed = false;

  ExecutiveProfile get profile => _profile;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> _loadFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_isDisposed) {
        return;
      }
      final savedName = prefs.getString(_keyDisplayName);
      final savedRole = prefs.getString(_keyRoleTitle);
      final savedEmail = prefs.getString(_keyEmail);
      final savedInitials = prefs.getString(_keyInitials);
      final savedAvatar = prefs.getString(_keyAvatarPath);

      if (savedName != null ||
          savedRole != null ||
          savedEmail != null ||
          savedInitials != null ||
          savedAvatar != null) {
        _profile = _profile.copyWith(
          displayName: savedName ?? _profile.displayName,
          roleTitle: savedRole ?? _profile.roleTitle,
          email: savedEmail ?? _profile.email,
          initials: savedInitials ?? _profile.initials,
          avatarImagePath: savedAvatar ?? _profile.avatarImagePath,
        );
        notifyListeners();
      }
    } catch (_) {
      // Ignore storage errors in environments without platform channels (e.g. tests).
    }
  }

  Future<void> _persistIdentity() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_profile.displayName != null) {
        await prefs.setString(_keyDisplayName, _profile.displayName!);
      }
      if (_profile.roleTitle != null) {
        await prefs.setString(_keyRoleTitle, _profile.roleTitle!);
      }
      await prefs.setString(_keyEmail, _profile.email);
      await prefs.setString(_keyInitials, _profile.initials);
    } catch (_) {
      // Ignore storage errors in environments without platform channels.
    }
  }

  Future<void> _persistAvatarPath(String? path) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (path == null || path.isEmpty) {
        await prefs.remove(_keyAvatarPath);
      } else {
        await prefs.setString(_keyAvatarPath, path);
      }
    } catch (_) {
      // Ignore storage errors in environments without platform channels.
    }
  }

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
    _persistIdentity();
  }

  void updateAvatarImage(String? path) {
    _profile = path == null
        ? _profile.copyWith(clearAvatarImage: true)
        : _profile.copyWith(avatarImagePath: path);
    notifyListeners();
    _persistAvatarPath(path);
  }
}
