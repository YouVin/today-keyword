import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:todaykeyword/app/data/models/album_model.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';
import 'package:todaykeyword/app/modules/widgets/dialog/alert_two_button_dialog.dart';
import 'package:todaykeyword/app/modules/widgets/dialog/dialog_layout.dart';

class ImageSelectorController extends GetxController with StateMixin {
  final createPostController = Get.find<CreatePostController>();
  final imageList = <AssetEntity>[].obs;
  final scrollController = ScrollController();
  int nextPageNumber = 0;
  bool isLoading = false;

  @override
  Future<void> onInit() async {
    super.onInit();
    await initPhotos();
    scrollController.addListener(onScroll);
  }

  Future<bool> requestPermission() async {
    final result = await PhotoManager.requestPermissionExtend();
    bool isAuth = result.isAuth;
    if(isAuth == false) {
      await Get.dialog(DialogLayout(
        content: AlertTwoButtonDialog(
          title: "앨범에 접근할 권한이 없습니다.",
          confirmFunction: () async {
            PhotoManager.openSetting();
            Get.back();
            Get.back();
          },
          cancelFunction: () {
            isAuth = false;
            Get.back();
            Get.back();
          },
          confirmText: "설정",
          cancelText: "뒤로가기",
        ),
      ));
    }
    return isAuth;
  }

  Future<void> initPhotos() async {
    if(await requestPermission() == false) return;
    final assetPathList = await PhotoManager.getAssetPathList(
      onlyAll: true,
      type: RequestType.image,
      filterOption: FilterOptionGroup(
        orders: [
          const OrderOption(type: OrderOptionType.createDate, asc: false),
        ],
      ),
    );
    for (var album in assetPathList) {
      final assetCount = await album.assetCountAsync;
      if (assetCount > 0) {
        final imageList = await album.getAssetListPaged(page: 0, size: 1);
        if (imageList.isEmpty) {
          break;
        }
        final thumb = await imageList.first.thumbnailDataWithSize(const ThumbnailSize(180, 180));
        createPostController.albums.add(
          AlbumModel(
            thumb: thumb ?? Uint8List(0),
            title: album.name,
            assetCount: assetCount,
            album: album,
          ),
        );
      }
    }
    if (createPostController.albums.isEmpty) {
      change(null, status: RxStatus.empty());
      return;
    }
    changeAlbum(createPostController.albums.first);
    change(null, status: RxStatus.success());
  }

  Future<void> fetchPhotos() async {
    if (isLoading == false && createPostController.selectedAlbum.value!.assetCount / 32 > nextPageNumber) {
      isLoading = true;
      final photos = await createPostController.selectedAlbum.value!.album.getAssetListPaged(page: nextPageNumber, size: 32);
      imageList.addAll(photos);
      nextPageNumber++;
      isLoading = false;
    }
  }

  Future<void> changeAlbum(AlbumModel album) async {
    createPostController.selectedAlbum(album);
    imageList.clear();
    nextPageNumber = 0;
    await fetchPhotos();
  }

  void selectImage(AssetEntity image) {
    if (createPostController.selectedImages.contains(image)) {
      createPostController.selectedImages.remove(image);
    } else if (createPostController.selectedImages.length <= 4) {
      createPostController.selectedImages.add(image);
    }
  }

  void onScroll() {
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.position.pixels;
    if (maxScroll - currentScroll < Get.width) {
      fetchPhotos();
    }
  }
}
