import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/comment_model.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';

class CommentController extends GetxController{
  late final PostModel postModel;
  final postController = Get.find<PostController>();
  final isSliverAppBarExpanded = true.obs;
  late StreamSubscription<bool> keyboardSubscription;
  late ScrollController scrollController;
  final comments = <CommentModel>[].obs;
  final textFieldFocusNode = FocusNode();
  final selectedParentComment = ''.obs;
  final selectedParentIndex = RxnInt();
  final commentController = TextEditingController();

  Future<void> getComments() async {
    comments.assignAll(await postController.getComments(postModel.id));
    update();
  }

  Future<List<String>> patchCommentLike(String commentId) async {
    return await postController.patchCommentLike(postModel.id, commentId);
  }

  Future<void> postCreateComment() async {
    if (selectedParentComment.isNotEmpty) {
      final newComment = await postController.postCreateComment(postModel.id, selectedParentComment.value, commentController.text);
      comments[selectedParentIndex.value!].childComments.add(newComment);
    } else {
      final newComment = await postController.postCreateComment(postModel.id, null, commentController.text);
      comments.insert(0, newComment);
    }
    commentController.clear();
    cancelReply(false);
    Get.focusScope?.unfocus();
    update();
  }

  int countCommentLength() {
    int sum = 0;
    for (CommentModel comment in comments) {
      sum += 1 + comment.childComments.length;
    }
    return sum;
  }

  void cancelReply(bool visible) {
    if (!visible) {
      selectedParentIndex.value = null;
      selectedParentComment.value = '';
    }
  }

  void initScrollController() {
    scrollController = ScrollController()
      ..addListener(() {
        if (scrollController.hasClients && scrollController.offset > (100.0.wp - Get.mediaQuery.padding.top - kToolbarHeight)) {
          isSliverAppBarExpanded.value = false;
        } else {
          isSliverAppBarExpanded.value = true;
        }
      });
  }

  Future<void> deleteComment(String commentId) async {
    await postController.deleteComment(postModel.id, commentId);
    await getComments();
  }

  @override
  Future<void> onInit() async {
    postModel = Get.arguments;
    initScrollController();
    getComments();
    final keyboardVisibilityController = KeyboardVisibilityController();
    keyboardSubscription = keyboardVisibilityController.onChange.listen((bool visible) {
      cancelReply(visible);
    });
    super.onInit();
  }

  @override
  void onClose() {
    keyboardSubscription.cancel();
    super.onClose();
  }

}