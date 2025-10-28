import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/comment_model.dart';
import 'package:todaykeyword/app/data/providers/post/post_provider.dart';

const Map<String, int> intervals = {
  '년': 31536000,
  '개월': 2592000,
  '주': 604800,
  '일': 86400,
  '시간': 3600,
  '분': 60,
  '초': 1
};

class PostController extends GetxController {
  final provider = Get.find<PostProvider>();

  static String formatCreatedAt(String createdAt) {
    final seconds = int.parse(DateTime.now()
        .difference(DateTime.parse(createdAt))
        .inSeconds
        .toString());
    bool isContinue = true;
    String parsedData = '';
    int counter;
    for (final e in intervals.entries) {
      counter = (seconds / e.value).floor();
      if (counter > 0 && isContinue) {
        if (counter == 1) {
          parsedData = '$counter${e.key} 전';
          isContinue = false;
        } else {
          parsedData = '$counter${e.key} 전';
          isContinue = false;
        }
      }
    }
    return parsedData;
  }

  Future<List<String>> patchCommentLike(String postId, String commentId) async {
    final response = await provider.patchCommentLike(postId, commentId);
    return List.castFrom(response.body);
  }

  Future<List<String>> patchLike(String postId) async {
    final response = await provider.patchLike(postId);
    return List.castFrom(response.body['like']);
  }

  Future<List<String>> patchBookmark(postId) async {
    final response = await provider.patchBookmark(postId);
    return List.castFrom(response.body['bookmarkPosts']);
  }

  Future<void> deletePost(String postId) async {
    await provider.deletePost(postId);
  }

  Future<List<CommentModel>> getComments(String postId) async {
    final response = await provider.getComments(postId);
    return response.body
        .map<CommentModel>((comment) => CommentModel.fromJson(comment))
        .toList();
  }

  Future<void> deleteComment(String postId, String commentId) async {
    await provider.deleteComment(postId, commentId);
  }

  Future<CommentModel> postCreateComment(
      String postId, String? parentId, String comment) async {
    final response =
        await provider.postCreateComment(postId, parentId, comment);
    return CommentModel.fromJson(response.body);
  }

  Future<void> patchStoredPost(
      String postId) async {
    await provider.patchStoredPost(postId);
  }

}
