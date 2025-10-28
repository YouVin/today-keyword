import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/notification_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';

class NotificationController extends GetxController with StateMixin{
  //provider 선언
  final provider = Get.find<HomeProvider>();
  final notifications = <NotificationModel>[].obs;

  Future<void> fetch() async {
    final response = await provider.getNotifications();
    notifications.assignAll(response.body
        .map<NotificationModel>((notification) => NotificationModel.fromJson(notification))
        .toList());
    change(null, status: RxStatus.success());
  }

  @override
  void onInit() {
    super.onInit();
    fetch();
  }
}