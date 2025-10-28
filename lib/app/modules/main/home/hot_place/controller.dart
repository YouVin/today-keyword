import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/post/post_provider.dart';

class HotPlaceController extends GetxController {
  final provider = Get.find<PostProvider>();
  final markers = <PostModel>[];
  final isSliverAppBarExpanded = true.obs;
  late ScrollController scrollController;

  void initScrollController() {
    scrollController = ScrollController()
      ..addListener(() {
        if (scrollController.hasClients && scrollController.offset > (45.0.wp  - kToolbarHeight)) {
          isSliverAppBarExpanded.value = false;
        } else {
          isSliverAppBarExpanded.value = true;
        }
      });
  }

  Future<void> fetch() async {
    await provider.getHotPlace();
  }

  @override
  void onInit() {
    initScrollController();
    super.onInit();
  }
}
