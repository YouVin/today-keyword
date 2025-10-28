import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/category_model.dart';
import 'package:todaykeyword/app/data/providers/post/post_provider.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/MarkerSelector/view.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';

class InputFormController extends GetxController {
  final provider = Get.find<PostProvider>();
  final createPostController = Get.find<CreatePostController>();
  final keywords = <CategoryModel>[].obs;
  final selectedKeywords = <CategoryModel>[].obs;
  final reviewController = TextEditingController();
  double rating = 3.0;

  Future<void> openBottomSheet(Widget widget) async {
    final categoryId = createPostController.marker.value?.category.id;
    if(categoryId == null) return;
    final response = await provider.getKeywords(createPostController.marker.value!.category.id);
    keywords.assignAll(response.body.map<CategoryModel>((category)=>CategoryModel.fromJson(category)).toList());
    await Get.bottomSheet(widget,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(topRight: Radius.circular(5.0.wp), topLeft: Radius.circular(5.0.wp))));
    checkValidate();
  }

  void checkValidate(){
    if(createPostController.marker.value != null && reviewController.text.isNotEmpty && selectedKeywords.isNotEmpty){
      createPostController.isValidate.value = true;
    }
  }

  Future<void> selectMarker() async {
    final marker = await Get.to(() => const MarkerSelector());
    if (marker != null) {
      createPostController.marker.value = marker;
      checkValidate();
    }
  }
}
