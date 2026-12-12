import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utils/myServices.dart';
class WelcomeRepository {
  WelcomeRepository({SharedPreferences? preferences})
    : _preferences = preferences ?? Get.find<Myservices>().sharedPref;

  final SharedPreferences _preferences;

  static const String seenKey = 'welcomeSeen';


  bool get hasSeenWelcome => _preferences.getBool(seenKey) ?? false;

  Future<void> markWelcomeSeen() => _preferences.setBool(seenKey, true);
}
