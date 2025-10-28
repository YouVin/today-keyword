import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/user_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:todaykeyword/app/data/services/firebase_auth_service.dart';
import 'package:todaykeyword/app/modules/main/controller.dart';

class UserService {
  late UserModel user;

  UserService._privateConstructor();
  static final UserService _instance = UserService._privateConstructor();

  factory UserService() {
    return _instance;
  }

  String getService(){
    switch(user.service){
      case 'kakao':
        return '카카오';
      case 'google':
        return '구글';
      case 'apple':
        return '애플';
    }
    return '';
  }

  Future<void> setUserModel() async {
    try {
      late String userId;

      await FirebaseAuth.instance.currentUser?.getIdTokenResult().then((value) {
        userId = value.claims!['userId'];
      });

      final response = await Get.find<HomeProvider>().getUser(userId);
      user = UserModel.fromJson(response.body);
    } catch(e){
      Get.delete<LayoutController>();
      FirebaseAuthService().logout();
    }
  }
}
