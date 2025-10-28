import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/comment_model.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';

class PostDetailController extends GetxController with StateMixin{
  PostDetailController(this.postModelId);
  final String postModelId;

  final provider = Get.find<HomeProvider>();
  final postModel = PostModel(id: '').obs;
  final postController = Get.find<PostController>();
  late StreamSubscription<bool> keyboardSubscription;
  late ScrollController scrollController;
  final isSliverAppBarExpanded = true.obs;
  final comments = <CommentModel>[].obs;
  final textFieldFocusNode = FocusNode();
  final selectedParentComment = ''.obs;
  final selectedParentIndex = RxnInt();
  final pageController = PageController();
  final commentController = TextEditingController();

  Future<void> fetch() async{
    final response = await provider.getPost(postModelId);
    postModel.value = PostModel.fromJson(response.body);
  }

  Future<void> postCreateComment() async {
    if (selectedParentComment.isNotEmpty) {
      final newComment = await postController.postCreateComment(postModel.value.id, selectedParentComment.value, commentController.text);
      comments[selectedParentIndex.value!].childComments.add(newComment);
    } else {
      final newComment = await postController.postCreateComment(postModel.value.id, null, commentController.text);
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

  Future<void> patchLike() async {
    postModel.value.like = await postController.patchLike(postModel.value.id);
    update();
  }

  Future<void> patchBookmark() async {
    UserService().user.bookmarkPosts = await postController.patchBookmark(postModel.value.id);
    update();
  }

  Future<void> patchStoredPost() async {
    await postController.patchStoredPost(postModel.value.id);
  }

  Future<void> getComments() async {
    comments.assignAll(await postController.getComments(postModel.value.id));
    update();
  }

  Future<List<String>> patchCommentLike(String commentId) async {
    return await postController.patchCommentLike(postModel.value.id, commentId);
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
    await postController.deleteComment(postModel.value.id, commentId);
    await getComments();
  }

  Future<void> deletePost() async {
    postController.deletePost(postModel.value.id);
    //todo 게시글 삭제시 보여줄 화면 그리기
  }

  @override
  Future<void> onInit() async {
      initScrollController();
      await fetch();
      getComments();
      change(null, status: RxStatus.success());
      final keyboardVisibilityController = KeyboardVisibilityController();
      keyboardSubscription =
          keyboardVisibilityController.onChange.listen((bool visible) {
            cancelReply(visible);
          });
      super.onInit();
  }

  @override
  void onClose() {
    keyboardSubscription.cancel();
    scrollController.dispose();
    super.onClose();
  }
}
