import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:todaykeyword/app/data/models/album_model.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/data/providers/post/post_provider.dart';
import 'package:todaykeyword/app/modules/main/home/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/input_form/controller.dart';
import 'package:todaykeyword/app/modules/widgets/dialog/alert_one_button_dialog.dart';

class CreatePostController extends GetxController with StateMixin {
  final provider = Get.find<PostProvider>();

  late final PageController pageController;
  List<AlbumModel> albums = [];
  final marker = Rxn<MarkerModel>();
  final selectedImages = <AssetEntity>[].obs;
  final croppedImages = <Uint8List>[].obs;
  final convertedImages = <Uint8List>[].obs;
  final selectedAlbum = Rxn<AlbumModel>();
  final pageNumber = 0.obs;
  final isValidate = false.obs;
  final isPosting = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    pageController = PageController();
    change(null, status: RxStatus.success());
  }

  Future<void> nextPage([int index = 1]) async {
    await pageController.animateToPage((pageController.page!).round() + index, duration: const Duration(milliseconds: 300), curve: Curves.fastOutSlowIn);
    pageNumber.value = pageController.page!.round();
  }

  Future<void> backPage([int index = 1]) async {
    await pageController.animateToPage((pageController.page!).round() - index, duration: const Duration(milliseconds: 300), curve: Curves.fastOutSlowIn);
    pageNumber.value = pageController.page!.round();
  }

  Future<List<Uint8List>> compressImage(List<Uint8List> images) async {
    List<Uint8List> compressedImage = [];
    for (var image in images) {
      compressedImage.add(await FlutterImageCompress.compressWithList(
        image,
        minHeight: 1080,
        minWidth: 1080,
        quality: 80,
      ));
    }
    return compressedImage;
  }

  List<MultipartFile> convertFromUint8ListToMultipartFile(List<Uint8List> images){
    int index = 0;
    return images.map<MultipartFile>((image) {
      index++;
      return MultipartFile(image, filename: 'image$index');
    }).toList();
  }

  Future<void> createPost() async {
    try {
      isPosting.value = true;
      final compressedImage = await compressImage(croppedImages);
      final List<MultipartFile> files = convertFromUint8ListToMultipartFile(compressedImage);
      FormData formData = FormData({
        'files': files,
        'marker': marker.value?.id,
        'review': Get
            .find<InputFormController>()
            .reviewController
            .text,
        'keywords': Get
            .find<InputFormController>()
            .selectedKeywords
            .map<String>((keyword) => keyword.id)
            .toList(),
        'rating': Get
            .find<InputFormController>()
            .rating,
      });
      final response = await provider.postCreatePost(formData);
      isPosting.value = false;
      if(response.statusCode != 200){
        Get.dialog(AlertOneButtonDialog(title: response.body["errorMessage"] ?? "게시글 작성 실패"));
        return;
      }
      Get.find<HomeController>().fetch();
      Get.back();
    } catch(e){
      isPosting.value = false;
    }
  }
}
