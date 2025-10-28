import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/image_cropper/controller.dart';
import 'package:todaykeyword/app/modules/widgets/custom_crop_image.dart';

class ImageCropper extends GetView<ImageCropperController> {
  ImageCropper({Key? key}) : super(key: key);
  final createPostController = Get.find<CreatePostController>();

  @override
  Widget build(BuildContext context) {
    Get.put(ImageCropperController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: Obx(() => controller.isProcessing.value
            ? const CupertinoActivityIndicator()
            : const Icon(
                Icons.crop,
                color: Colors.black,
              )),
        onPressed: () {
          controller.cropImage();
        },
      ),
      body: SafeArea(
        child: controller.obx(
          (state) => Column(
            children: [
              buildCrop(),
              buildImageList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildImageList() {
    return SizedBox(
      width: Get.width,
      height: 40.0.wp,
      child: Obx(
        () => ListView(
          shrinkWrap: true,
          padding: EdgeInsets.all(5.0.wp),
          scrollDirection: Axis.horizontal,
          children: [
            ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index) => SizedBox(
                width: 5.0.wp,
              ),
              itemBuilder: (BuildContext context, int index) => buildThumbnail(createPostController.convertedImages[index]),
              itemCount: createPostController.convertedImages.length,
            ),
            if (createPostController.convertedImages.isNotEmpty)
              SizedBox(
                width: 5.0.wp,
              ),
            ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index) => SizedBox(
                width: 5.0.wp,
              ),
              itemBuilder: (BuildContext context, int index) => Stack(
                children: [
                  buildThumbnail(createPostController.croppedImages[index], true),
                  Positioned(
                      right: 2.0.wp,
                      bottom: 2.0.wp,
                      child: Icon(
                        CupertinoIcons.check_mark_circled_solid,
                        color: Colors.green,
                        size: 20.0.sp,
                      )),
                ],
              ),
              itemCount: createPostController.croppedImages.length,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildThumbnail(Uint8List image, [isCroppedImage = false]) {
    return GestureDetector(
      onTap: () async {
        controller.selectThumbnail(image, isCroppedImage);
      },
      child: Obx(
        () => Container(
          width: 30.0.wp,
          height: 30.0.wp,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3.0.wp),
            boxShadow: [
              BoxShadow(color: Colors.grey.withOpacity(0.4), blurRadius: 1.0.wp, spreadRadius: 0.7.wp, offset: const Offset(0, 0)),
            ],
            border: controller.selectedImage.value == image ? Border.all(color: Colors.green, width: 2) : null,
            color: Colors.grey,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3.0.wp),
            child: Image.memory(
              image,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCrop() {
    return Expanded(
      child: Obx(() {
        if (controller.isLoading.value == false) {
          if (controller.croppedTempImage.value == null) {
            return CustomCrop(
                aspectRatio: 1,
                withCircleUi: false,
                controller: controller.cropController,
                image: controller.selectedImage.value,
                onStatusChanged: (state) {
                  if (state == CropStatus.cropping) {
                    controller.isProcessing.value = true;
                  } else if (state == CropStatus.ready) {
                    controller.isProcessing.value = false;
                    controller.isLoading.value = false;
                  } else if (state == CropStatus.nothing) {
                  } else if (state == CropStatus.loading) {}
                },
                onCropped: (cropped) {
                  controller.onCropped(cropped);
                },
                interactive: false,
                initialSize: 1,
                cornerDotBuilder: (size, cornerIndex) {
                  return const DotControl(
                    padding: 10,
                  );
                },
                loadingWidget: buildLoadImage());
          } else {
            return Material(
              color: Colors.grey,
              child: Stack(
                children: [
                  Center(
                    child: Image.memory(
                      controller.croppedTempImage.value!,
                      frameBuilder: ((context, child, frame, wasSynchronouslyLoaded) {
                        if (wasSynchronouslyLoaded) return child;
                        return frame != null ? child : buildLoadImage();
                      }),
                    ),
                  ),
                  Positioned(
                    right: 2.0.wp,
                    bottom: 2.0.wp,
                    child: buildCropComplete(),
                  ),
                ],
              ),
            );
          }
        }
        return buildLoadImage();
      }),
    );
  }

  Container buildLoadImage([isCrop = false]) {
    return Container(
      width: Get.width,
      color: Colors.grey,
      alignment: Alignment.center,
      child: Text(
        isCrop ? '이미지 자르는 중..' : '이미지 불러오는 중..',
        style: TextStyle(color: Colors.white, fontSize: 11.0.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildCropComplete() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            controller.croppedTempImage.value = null;
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.0.wp, vertical: 2.0.wp),
            decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius: BorderRadius.circular(5.0.wp),
            ),
            child: Text(
              '되돌리기',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 11.0.sp),
            ),
          ),
        ),
        SizedBox(
          width: 2.0.wp,
        ),
        GestureDetector(
          onTap: () {
            controller.completeCrop();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.0.wp, vertical: 2.0.wp),
            decoration: BoxDecoration(
              color: Colors.black38,
              borderRadius: BorderRadius.circular(5.0.wp),
            ),
            child: Text(
              '완료',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 11.0.sp),
            ),
          ),
        ),
      ],
    );
  }

// Widget buildPreview() {
//   return GestureDetector(
//     onTap: () {
//       controller.isPreviewing.toggle();
//     },
//     child: Container(
//       padding: EdgeInsets.symmetric(horizontal: 4.0.wp, vertical: 2.0.wp),
//       decoration: BoxDecoration(
//         color: Colors.black38,
//         borderRadius: BorderRadius.circular(5.0.wp),
//       ),
//       child: Obx(
//         () => Text(
//           controller.isPreviewing.value ? '미리보기 취소' : '미리보기',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 11.0.sp),
//         ),
//       ),
//     ),
//   );
// }

}
