import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/enums/faliure.dart';
import '../../../core/utils/myServices.dart';

/// Sign-in for the account the user created in the sign-up flow.
///
/// The backend is not connected yet, so [login] throws a [ServerFailure]
/// instead of pretending the credentials worked and opening the home screen.
class LoginRepository {
  LoginRepository({SharedPreferences? preferences})
    : _preferences = preferences ?? Get.find<Myservices>().sharedPref;

  final SharedPreferences _preferences;

  /// Last email the user signed in with, so the field is not empty on return.
  static const String emailKey = 'loginEmail';

  String? get lastEmail => _preferences.getString(emailKey);

  /// Sends the credentials and stores the session.
  ///
  /// TODO(api): call POST /auth/login here, save the token, then
  /// `await rememberEmail(email)`. Until that endpoint exists there is nothing
  /// to call, so this fails loudly.
  Future<void> login({required String email, required String password}) async {
    throw const ServerFailure('تسجيل الدخول لسه مش متوصل بالسيرفر');
  }

  Future<void> rememberEmail(String email) =>
      _preferences.setString(emailKey, email);
}
