class SignupNotConnectedException implements Exception {
  const SignupNotConnectedException();

  String get message =>
      'التسجيل لسه مش متوصل بالباك إند، فمفيش حساب اتعمل.';
}

class SignupPatientRepository {
  Future<List<String>> loadConditionOptions() async => const <String>[];

  Future<void> registerPatient({
    required String name,
    required String email,
    String? conditionType,
    required String password,
  }) async {
   // throw const SignupNotConnectedException();
  }
}
