import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/myServices.dart';

/// What the success screen records once the user leaves it: the sign-up is
/// finished, so a later launch can skip it.
class SignupSuccessRepository {
  SignupSuccessRepository({SharedPreferences? preferences})
    : _preferences = preferences ?? Get.find<Myservices>().sharedPref;

  final SharedPreferences _preferences;

  static const String finishedKey = 'signupFinished';
  static const String roleKey = 'signupRole';

  bool get hasFinishedSignup => _preferences.getBool(finishedKey) ?? false;

  /// Marks the flow as finished and drops the half-done role choice.
  Future<void> markSignupFinished() async {
    await _preferences.setBool(finishedKey, true);
    if ( _preferences.containsKey(roleKey)) {
      await _preferences.remove(roleKey);
    }
  }
}
