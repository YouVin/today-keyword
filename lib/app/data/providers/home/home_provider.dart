import 'package:get/get.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/providers/base_connect.dart';

class HomeProvider extends BaseConnect {
  Future<Response> getUser(String userId) => get('$domain/user/$userId');

  Future<Response> getPosts() => get('$domain/post');

  Future<Response> getPost(String postId) => get('$domain/post/$postId');

  Future<Response> createMarker(String lat, String lng, String category,
          String store, String address) =>
      post('$domain/marker/createMarker', {
        "lat": lat,
        "lng": lng,
        "category": category,
        "store": store,
        "address": address
      });

  Future<Response> getMarker() => get('$domain/marker');

  Future<Response> getPostsFromMarker(String markerId) =>
      get('$domain/marker/$markerId');

  Future<Response> getNotifications() => get('$domain/user/notification');
  Future<Response> getProfile(String userId) =>
      get('$domain/user/profile/$userId');
  Future<Response> getBookmark(String userId) =>

      get('$domain/user/bookmark/$userId');
  Future<Response> getSearch(String search, String type) =>
      get('$domain/search', query: {"content": search, "type": type});

  Future<Response> getStored() => get('$domain/user/stored');
}
