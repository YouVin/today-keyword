import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/image_selector/controller.dart';

class ImageSelector extends GetView<ImageSelectorController> {
  final createPostController = Get.find<CreatePostController>();

  ImageSelector({Key? key}) : super(key: key);

  Widget buildImageList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => AnimatedContainer(
            curve: Curves.easeInOut,
            duration: const Duration(milliseconds: 200),
            height: Get.find<CreatePostController>().selectedImages.isEmpty ? 0 : 19.0.wp,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(2.0.wp),
              itemBuilder: (BuildContext context, int index) => buildSelectedImage(Get.find<CreatePostController>().selectedImages[index], index),
              separatorBuilder: (BuildContext context, int index) => SizedBox(
                width: 2.0.wp,
              ),
              itemCount: Get.find<CreatePostController>().selectedImages.length,
            ),
          ),
        ),
        Expanded(
          child: Obx(
            () => GridView.builder(
                controller: controller.scrollController,
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 1,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 1,
                ),
                itemCount: controller.imageList.length,
                itemBuilder: (BuildContext context, int index) {
                  return buildImage(controller.imageList[index], index);
                }),
          ),
        ),
      ],
    );
  }

  Widget buildImage(AssetEntity asset, int index) {
    return FutureBuilder(
        future: asset.thumbnailDataWithSize(
          const ThumbnailSize(180, 180),
        ),
        builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
          if (snapshot.hasData) {
            return Obx(
              () => Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.selectImage(controller.imageList[index]);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        border: createPostController.selectedImages.contains(asset) ? Border.all(color: const Color(0xffffdb72), width: 2) : null,
                      ),
                      width: double.infinity,
                      height: double.infinity,
                      child: Image.memory(
                        snapshot.data!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (createPostController.selectedImages.contains(asset))
                    Positioned(
                      top: 1.0.wp,
                      right: 1.0.wp,
                      child: Container(
                        alignment: Alignment.center,
                        width: 6.0.wp,
                        height: 6.0.wp,
                        decoration: const BoxDecoration(
                          color: Color(0xffffdb72),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          (createPostController.selectedImages.indexWhere((element) => element == asset) + 1).toString(),
                          style: TextStyle(color: Colors.black, fontSize: 9.0.sp, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                ],
              ),
            );
          } else {
            return Container();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    Get.put(ImageSelectorController());
    return controller.obx(
      (status) => buildImageList(),
      onError: (errorMessage) => Center(child: Text(errorMessage.toString(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),)),
      onEmpty: const Center(child: Text("앨범을 찾을 수 없습니다.", style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),)),
      onLoading: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget buildSelectedImage(AssetEntity asset, int index) {
    return FutureBuilder(
        future: asset.thumbnailDataWithSize(
          const ThumbnailSize(100, 100),
        ),
        builder: (_, AsyncSnapshot<Uint8List?> snapshot) {
          if (snapshot.hasData) {
            return Obx(
              () => Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(1.0.wp),
                    child: Container(
                      color: Colors.grey[300],
                      width: 15.0.wp,
                      height: 15.0.wp,
                      child: Image.memory(
                        snapshot.data!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (Get.find<CreatePostController>().selectedImages.contains(asset))
                    Positioned(
                      top: -1.0.wp,
                      right: -1.0.wp,
                      child: InkWell(
                        onTap: () {
                          Get.find<CreatePostController>().selectedImages.removeAt(index);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 5.0.wp,
                          height: 5.0.wp,
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.6),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            CupertinoIcons.xmark,
                            size: 9.0.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                ],
              ),
            );
          } else {
            return Container();
          }
        });
  }
}
