import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';

class ProfileController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final provider = Get.find<HomeProvider>();
  final posts = <PostModel>[].obs;
  final bookmarks = <PostModel>[].obs;

  @override
  Future<void> onInit() async {
    tabController = TabController(length: 2, vsync: this);
    changeTab(0);
    super.onInit();
  }

  Future<void> getPosts() async {
    final response = await provider.getProfile(UserService().user.id);
    posts.assignAll(response.body['posts']
        .map<PostModel>((post) => PostModel.fromJson(post))
        .toList());
  }

  Future<void> getBookmarks() async {
    final response = await provider.getBookmark(UserService().user.id);
    bookmarks.assignAll(response.body['bookmarkPosts']
        .map<PostModel>((post) => PostModel.fromJson(post))
        .toList());
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future<void> changeTab(value) async {
    switch (value) {
      case 0:
        await getPosts();
        break;
      case 1:
        await getBookmarks();
    }
    update();
  }
}
