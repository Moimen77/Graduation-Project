// ignore_for_file: file_names

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Myservices extends GetxService {
  late SharedPreferences sharedPref;

  Future<Myservices> init() async {
    sharedPref = await SharedPreferences.getInstance();
    return this;
  }
}

Future initializeservices() async {
  await Get.putAsync(() => Myservices().init());
}
