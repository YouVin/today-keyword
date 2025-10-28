
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/image_cropper/view.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/image_selector/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/image_selector/view.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/input_form/view.dart';

class CreatePost extends GetView<CreatePostController> {
  const CreatePost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          title: Obx(() {
            switch (controller.pageNumber.value) {
              case 0:
                return buildImageSelectorTitle();
              case 1:
              case 2:
              default:
                return const SizedBox.shrink();
            }
          }),
          leading: Obx(() {
            switch (controller.pageNumber.value) {
              case 0:
              case 1:

              case 2:
                return buildCancel();
              default:
                return const SizedBox.shrink();
            }
          }),
          actions: [
            Obx(() {
              switch (controller.pageNumber.value) {
                case 0:
                  return buildImageSelectorNext();
                case 1:
                  return buildImageCropperNext();
                case 2:
                  return buildCreatePost();
                default:
                  return const SizedBox.shrink();
              }
            }),
          ]),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: controller.pageController,
              children: [
                ImageSelector(),
                ImageCropper(),
                InputForm(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildImageCropperNext() {
    return TextButton(
      onPressed: controller.croppedImages.length == controller.selectedImages.length
          ? () async {
              controller.nextPage();
            }
          : null,
      child: Text(
        "다음",
        style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget buildCreatePost() {
    return TextButton(
      onPressed: controller.isValidate.value
          ? () async {
              controller.createPost();
            }
          : null,
      child: controller.isPosting.value
          ? const CupertinoActivityIndicator()
          : Text(
              "작성",
              style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.w600),
            ),
    );
  }

  TextButton buildImageSelectorNext() {
    return TextButton(
      onPressed: controller.selectedImages.isNotEmpty
          ? () async {
              controller.nextPage();
            }
          : null,
      child: Text(
        "다음",
        style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget buildBackPage() {
    return TextButton(
      onPressed: () {
        controller.backPage();
      },
      child: Icon(
        CupertinoIcons.chevron_left,
        color: Colors.black,
        size: 5.0.wp,
      ),
    );
  }

  Widget buildCancel() {
    return TextButton(
      onPressed: () {
        Get.back();
      },
      child: Icon(
        CupertinoIcons.xmark,
        color: Colors.black,
        size: 5.0.wp,
      ),
    );
  }

  GestureDetector buildImageSelectorTitle() {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          buildAlbumSelector(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0.wp),
          ),
          backgroundColor: Colors.white,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            controller.selectedAlbum.value == null ? '' : controller.selectedAlbum.value!.title,
          ),
          Icon(
            Icons.arrow_drop_up,
            size: 11.0.sp,
          ),
        ],
      ),
    );
  }

  Widget buildAlbumSelector() {
    return ListView.separated(
      padding: EdgeInsets.all(5.0.wp),
      itemBuilder: (BuildContext context, int index) => Material(
        color: Colors.white,
        child: InkWell(
          borderRadius: BorderRadius.circular(2.0.wp),
          onTap: () {
            Get.find<ImageSelectorController>().changeAlbum(controller.albums[index]);
            Get.back();
          },
          child: Padding(
            padding: EdgeInsets.all(1.0.wp),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(2.0.wp),
                child: SizedBox(
                  width: 15.0.wp,
                  height: 15.0.wp,
                  child: Image.memory(
                    controller.albums[index].thumb,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(
                width: 5.0.wp,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.albums[index].title,
                    style: TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    controller.albums[index].assetCount.toString(),
                    style: TextStyle(fontSize: 11.0.sp),
                  ),
                ],
              )
            ]),
          ),
        ),
      ),
      itemCount: controller.albums.length,
      separatorBuilder: (BuildContext context, int index) => Divider(
        height: 4.0.wp,
      ),
    );
  }
}
