import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/myServices.dart';
import '../model/communication_mode.dart';
import '../model/home_need.dart';

/// Thrown when a need is tapped but there is no backend to send it to.
///
/// The screen must not pretend the request went out, so the controller
/// catches this and tells the user instead of showing a success state.
class HomeNotConnectedException implements Exception {
  const HomeNotConnectedException(this.need);

  final HomeNeed need;

  String get message =>
      'طلب "${need.label}" لسه مش متوصل بالسيرفر، فمفيش حاجة اتبعتت.';
}

/// The two things the home screen remembers: the name to greet the user with,
/// and whether they picked touch or talking.
class HomeRepository {
  HomeRepository({SharedPreferences? preferences})
    : _preferences = preferences ?? Get.find<Myservices>().sharedPref;

  final SharedPreferences _preferences;

  static const String nameKey = 'userName';
  static const String modeKey = 'communicationMode';

  /// Name saved when the account was created, or null when there is none yet.
  String? get savedName {
    final String? name = _preferences.getString(nameKey)?.trim();
    return (name == null || name.isEmpty) ? null : name;
  }

  /// The design opens on talking, so that stays the default until the user
  /// picks something else.
  CommunicationMode get savedMode {
    final String? name = _preferences.getString(modeKey);
    for (final CommunicationMode mode in CommunicationMode.values) {
      if (mode.name == name) return mode;
    }
    return CommunicationMode.talk;
  }

  Future<void> saveMode(CommunicationMode mode) =>
      _preferences.setString(modeKey, mode.name);

  /// TODO(backend): POST the need and return the created request. Until that
  /// endpoint exists this always throws, so nothing is faked as sent.
  Future<void> sendNeed(HomeNeed need) async =>
      throw HomeNotConnectedException(need);
}
