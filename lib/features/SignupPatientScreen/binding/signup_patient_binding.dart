import 'package:get/get.dart';

import '../controllers/signup_patient_controller.dart';
import '../repo/signup_patient_repository.dart';

class SignupPatientBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupPatientRepository>(() => SignupPatientRepository());
    Get.lazyPut<SignupPatientController>(
      () => SignupPatientController(
        repository: Get.find<SignupPatientRepository>(),
      ),
    );
  }
}
