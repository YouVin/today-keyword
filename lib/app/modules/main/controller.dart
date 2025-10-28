import 'package:get/get.dart';
import 'package:todaykeyword/app/data/services/firebase_messaging_service.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';

class LayoutController extends GetxController with StateMixin {
  final selectedIndex = 0.obs;

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  @override
  Future<void> onInit() async {
    Get.put(FirebaseMessagingService());
    await UserService().setUserModel();
    change(null, status: RxStatus.success());
    super.onInit();
  }
}
