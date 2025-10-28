import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:todaykeyword/app/data/providers/post/post_provider.dart';
import 'package:todaykeyword/app/data/providers/service/service_provider.dart';
import 'package:todaykeyword/app/data/services/firebase_auth_service.dart';
import 'package:todaykeyword/app/modules/auth/view.dart';
import 'package:todaykeyword/app/modules/main/home/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/binding.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/view.dart';
import 'package:todaykeyword/app/modules/main/home/hot_place/view.dart';
import 'package:todaykeyword/app/modules/main/layout.dart';
import 'package:todaykeyword/app/modules/main/map/controller.dart';
import 'package:todaykeyword/app/modules/main/profile/stored_post//view.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';
import 'package:todaykeyword/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  KakaoSdk.init(nativeAppKey: 'b58ee449042b4f71ab5323d686d6e7d2');
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  PhotoManager.clearFileCache();
  Get.put(ServiceProvider(), permanent: true);
  Get.put(FirebaseAuthService());
  Get.lazyPut(() => MapViewerController());
  Get.put(HomeProvider());
  Get.put(PostProvider());
  Get.put(PostController());
  Get.put(HomeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(
          name: '/create-post',
          page: () => const CreatePost(),
          binding: CreatePostBinding(),
        ),
        GetPage(
          name: '/hot-place',
          page: () => const HotPlace(),
        ),
        GetPage(name: "/stored_post",
            page: ()=> const StoredPost()),
      ],
      title: 'today_keyword Dev',
      theme: ThemeData(
        fontFamily: 'SUIT',
        primaryColor: Colors.white,
        appBarTheme: AppBarTheme(
          color: Colors.white,
          centerTitle: false,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black, size: 22.0.sp),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 15.0.sp, fontWeight: FontWeight.w700),
          actionsIconTheme: IconThemeData(color: Colors.black, size: 22.0.sp),
        ),
      ),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Auth();
          } else {
            return Layout();
          }
        },
      ),
    );
  }
}
