import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/providers/service/service_provider.dart';

class FirebaseMessagingService extends GetxService{
  final provider = Get.find<ServiceProvider>();
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  Future<void> initFirebaseMessaging() async {
    final deviceToken = await FirebaseMessaging.instance.getToken();
    if(deviceToken != null) {
      await provider.patchPushToken(deviceToken);
    }

    await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
  }

  @override
  void onInit() {
    initFirebaseMessaging();
    super.onInit();
  }
}