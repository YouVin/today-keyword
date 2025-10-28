import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';

class StoredPostController extends GetxController {
  final provider =  Get.find<HomeProvider>();
  final posts = <PostModel>[].obs;

  Future<void> getStored()async {
    final response = await provider.getStored();
    posts.assignAll(response.body.reversed
        .map<PostModel>((post) => PostModel.fromJson(post))
        .toList());
  }

  @override
  void onInit() {
    getStored();
    super.onInit();
  }
}
