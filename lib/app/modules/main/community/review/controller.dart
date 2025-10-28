import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';

class ReviewController extends GetxController with StateMixin {
  final provider = Get.find<HomeProvider>();
  final posts = <PostModel>[].obs;

  Future<void> fetch() async {
    try {
      final response = await provider.getPosts();
      posts.assignAll(response.body['posts'].map<PostModel>((post) => PostModel.fromJson(post)).toList());
    } catch(e){
      print(e);
    }
  }

  @override
  onInit(){
    super.onInit();
    fetch();
  }

  List thumbList = <String>[
    "assets/images/cafe1.jpg",
    "assets/images/cafe2.jpg",
    "assets/images/cafe3.jpg",
    "assets/images/cafe1.jpg",
    "assets/images/cafe2.jpg",
    "assets/images/cafe3.jpg",
    "assets/images/cafe2.jpg",
  ];
}
