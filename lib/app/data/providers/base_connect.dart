import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class BaseConnect extends GetConnect {
  @override
  void onInit() {
    httpClient.addRequestModifier<Object?>((request) async {
      String idToken =
          await FirebaseAuth.instance.currentUser?.getIdToken() ?? '';
      request.headers['Authorization'] = "Bearer $idToken";
      return request;
    });

    httpClient.addResponseModifier<Object?>((request, response) async {
      if (response.statusCode == 401) {
        await FirebaseAuth.instance.signOut();
      }
      return response;
    });

    httpClient.timeout = const Duration(seconds: 15);
    super.onInit();
  }
}
