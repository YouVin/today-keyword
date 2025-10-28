import 'package:get/get.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/providers/base_connect.dart';

class ServiceProvider extends BaseConnect {
  Future<Response> postCreateCustomToken(user) => post("$domain/signin", user);
  Future<Response> postSignUp(user) => post("$domain/signup", user);
  Future<Response> getProfile() => get("$domain/user/myProfile");
  Future<Response> getPost() => get("$domain/post");
  Future<Response> patchPushToken(String pushToken) => patch("$domain/notification/setDeviceToken", { 'pushToken': pushToken});
}