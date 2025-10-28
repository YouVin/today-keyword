import 'package:get/get.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/providers/base_connect.dart';

class PostProvider extends BaseConnect {
  Future<Response> postCreatePost(FormData formData) => post(
        '$domain/post/create',
        formData,
      );

  Future<Response> postCreateComment(String postId, String? parentId, String comment) =>
      post('$domain/post/$postId/comment/create', {"comment": comment, "parentCommentId": parentId});

  Future<Response> patchCommentLike(String postId, String commentId) => patch('$domain/post/$postId/comment/$commentId/like', {});

  Future<Response> getComments(String postId) => get('$domain/post/$postId/comment');

  Future<Response> getHotPlace() => get('$domain/marker/hot-place');

  Future<Response> patchLike(String postId) => patch('$domain/post/$postId/like', {});

  Future<Response> patchBookmark(String postId) => patch('$domain/user/bookmark/$postId', {});

  Future<Response> deletePost(String postId) => delete('$domain/post/$postId');

  Future<Response> deleteComment(String postId, String commentId) => delete('$domain/post/$postId/comment/$commentId');

  Future<Response> getKeywords(String categoryId) => get('$domain/post/keywords/$categoryId');

  Future<Response> patchStoredPost(String postId) => patch('$domain/post/$postId/stored', {});
}
