import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/myServices.dart';
import '../model/user_role.dart';

/// Remembers which audience the user picked on the first sign-up step, so the
/// next screens (and a resumed sign-up) know whether this is a patient,
/// companion or doctor account.
class ChooseUsageRepository {
  ChooseUsageRepository({SharedPreferences? preferences})
    : _preferences = preferences ?? Get.find<Myservices>().sharedPref;

  final SharedPreferences _preferences;

  static const String roleKey = 'signupRole';

  UserRole? get savedRole {
    final String? name = _preferences.getString(roleKey);
    for (final UserRole role in UserRole.values) {
      if (role.name == name) return role;
    }
    return null;
  }

  Future<void> saveRole(UserRole role) =>
      _preferences.setString(roleKey, role.name);
}
