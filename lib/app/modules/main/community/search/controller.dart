import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';

enum StateValue { none, error, loading, success, empty }

class SearchController extends GetxController with StateMixin {
  final posts = <PostModel>[].obs;
  final provider = Get.find<HomeProvider>();
  final textEditingController = TextEditingController();
  final isEmpty = true.obs;
  final searchState = StateValue.none.obs;

  Future<void> search(String search) async {
    searchState.value = StateValue.loading;
    final response = await provider.getSearch(search, "review");
    if (response.statusCode == 200) {
      if (response.body.isEmpty) {
        searchState.value = StateValue.empty;
        return;
      }
      posts.assignAll(response.body.map<PostModel>((post) => PostModel.fromJson(post)).toList());
      searchState.value = StateValue.success;
      return;
    }
    searchState.value = StateValue.error;
    return;
  }

  @override
  void onInit() {
    textEditingController.addListener(() {
      isEmpty.value = textEditingController.text.isEmpty ? true : false;
    });
    super.onInit();
  }
}
