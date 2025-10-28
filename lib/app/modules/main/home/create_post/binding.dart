import 'package:get/get.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';

class CreatePostBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CreatePostController());
  }
}
