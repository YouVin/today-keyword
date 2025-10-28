import 'dart:io';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';

class ImageCropperController extends GetxController with StateMixin {
  final createPostController = Get.find<CreatePostController>();
  late final List<AssetEntity> images;
  final isProcessing = true.obs; //보이지않는 상태
  final isLoading = false.obs; //직접적인 화면 상태변경
  // final isPreviewing = false.obs;
  bool isCroppedImage = false; //크롭된 이미지를 다시 크롭할 경우
  final cropController = CropController();
  final selectedImage = Uint8List(0).obs;
  final croppedTempImage = Rxn<Uint8List>();

  Future<void> convertUInt8List() async {
    createPostController.convertedImages.clear();
    for (var image in images) {
      File? file;
      file = await image.file;
      Uint8List convertedImage = file!.readAsBytesSync();
      if(image.width == image.height){
        createPostController.croppedImages.add(convertedImage);
      } else {
        createPostController.convertedImages.add(convertedImage);
      }
    }
  }

  @override
  void onInit() async {
    images = Get.find<CreatePostController>().selectedImages;
    await convertUInt8List();
    selectedImage.value = createPostController.convertedImages.first;
    change(null, status: RxStatus.success());
    super.onInit();
  }

  void cropImage() {
    if(!isProcessing.value && !isLoading.value && croppedTempImage.value == null) {
      cropController.crop();
    }
  }

  void completeCrop() {
    isProcessing.value = true;
    createPostController.croppedImages.add(croppedTempImage.value!);
    isCroppedImage ? createPostController.croppedImages.remove(selectedImage.value) : createPostController.convertedImages.remove(selectedImage.value);
    croppedTempImage.value = null;
    if (createPostController.convertedImages.isNotEmpty) {
      selectedImage.value = createPostController.convertedImages.first;
      isCroppedImage = false;
    } else {
      Get.snackbar('이미지 자르기', '모든 이미지를 정방향으로 잘랐습니다!');
      selectedImage.value = createPostController.croppedImages.last;
      isCroppedImage = true;
    }
    isProcessing.value = false;
  }

  void onCropped(Uint8List cropped) {
    croppedTempImage.value = cropped;
  }

  Future<void> selectThumbnail(Uint8List image, bool isCroppedImage) async {
    if (isProcessing.value == false) {
      if (croppedTempImage.value != null) {
        croppedTempImage.value = null;
      }
      this.isCroppedImage = isCroppedImage? true : false;
      isProcessing.value = true;
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 100), () {
        selectedImage.value = image;
      });
      isLoading.value = false;
    }
  }
}
