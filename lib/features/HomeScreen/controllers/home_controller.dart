import 'package:get/get.dart';

import '../../../core/utils/AppSnackPar.dart';
import '../model/communication_mode.dart';
import '../model/home_need.dart';
import '../repo/home_repository.dart';

class HomeController extends GetxController {
  HomeController({required this._repository});

  final HomeRepository _repository;

  /// The eight cards, in design order.
  final List<HomeNeed> needs = HomeNeed.values;

  /// Touch or talking; restored from the last session.
  final Rx<CommunicationMode> mode = CommunicationMode.talk.obs;

  /// Only the communication tab exists so far, so this stays at 0.
  final RxInt currentTab = 0.obs;

  final RxBool isBusy = false.obs;

  @override
  void onInit() {
    super.onInit();
    mode.value = _repository.savedMode;
  }

  /// "أهلا يا أحمد" when the account has a name, plain greeting otherwise.
  String get greeting {
    final String? name = _repository.savedName;
    return name == null ? 'أهلا بيك' : 'أهلا يا $name';
  }

  Future<void> selectMode(CommunicationMode value) async {
    if (mode.value == value) return;
    mode.value = value;
    await _repository.saveMode(value);
    if (value == CommunicationMode.talk) {
      AppSnackBar.info(
        'الاختيار اتحفظ، بس المايك لسه مش متوصل.',
        title: 'وضع الكلام لسه مش شغال',
      );
    }
  }

  Future<void> onNeedTap(HomeNeed need) async {
    if (isBusy.value) return;
    isBusy.value = true;
    try {
      await _repository.sendNeed(need);
    } on HomeNotConnectedException catch (error) {
      AppSnackBar.warning(error.message, title: 'الطلب لسه مش متوصل');
    } finally {
      isBusy.value = false;
    }
  }

  void onBellTap() {
    AppSnackBar.info('شاشة التنبيهات لسه متعملتش.', title: 'مفيش تنبيهات للعرض');
  }

  void onTabTap(int index) {
    if (index == currentTab.value) return;
    AppSnackBar.info(
      'الصفحة دي لسه متعملتش.',
      title: 'التواصل هي الصفحة الجاهزة دلوقتي',
    );
  }
}
