import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';

class HomeController extends GetxController with StateMixin {
  final provider = Get.find<HomeProvider>();
  final posts = <PostModel>[].obs;

  Future<void> fetch() async {
    final response = await provider.getPosts();
    posts.assignAll(response.body['posts']
        .map<PostModel>((post) => PostModel.fromJson(post))
        .toList());
  }
}
