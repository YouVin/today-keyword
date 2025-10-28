import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart' as kakao;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:todaykeyword/app/data/providers/service/service_provider.dart';
import 'package:todaykeyword/app/modules/auth/signup.dart';
import 'package:todaykeyword/app/modules/widgets/dialog/alert_one_button_dialog.dart';

enum Service { kakao, google, apple }

class FirebaseAuthService extends GetxService {
  final provider = Get.find<ServiceProvider>();
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );

  Future<void> signIn(Service service) async {
    Map<String, String>? params;
    switch (service) {
      case Service.kakao:
        params = await kakaoSignIn();
        break;
      case Service.google:
        params = await googleSignIn();
        break;
      case Service.apple:
        params = await appleSignIn();
        break;
    }
    if(params == null){
      Get.dialog(const AlertOneButtonDialog(title: '소셜 로그인에 실패했습니다.'));
      return;
    }
    final customToken = await getCustomToken(params);
    if(customToken == null) {
      Get.dialog(const AlertOneButtonDialog(title: '커스텀 토큰 발급에 실패했습니다.'));
      return;
    }
    await signInWithCustomToken(customToken);
  }

  Future<Map<String, String>?> googleSignIn() async {
    try {
      GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;
      final googleAuth = await googleUser.authentication;
      GoogleAuthProvider.credential(accessToken: googleAuth.accessToken, idToken: googleAuth.idToken);
      return {
        "service": "google",
        "email": googleUser.email,
        "uid": 'google:${googleUser.id}',
      };
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, String>?> kakaoSignIn() async {
    try {
      bool isInstalled = await kakao.isKakaoTalkInstalled();
      if (isInstalled) {
        await kakao.UserApi.instance.loginWithKakaoTalk();
      } else {
        await kakao.UserApi.instance.loginWithKakaoAccount();
      }
      final kakaoUser = await kakao.UserApi.instance.me();
      return {
        "service": "kakao",
        "email": kakaoUser.kakaoAccount?.email ?? '',
        "uid": 'kakao:${kakaoUser.id.toString()}',
      };
    } catch (error) {
      return null;
    }
  }

  Future<Map<String, String>?> appleSignIn() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      if (credential.userIdentifier == null) return null;
      return {
        "service": "apple",
        "email": credential.email ?? '',
        "uid": 'apple:${credential.userIdentifier.toString()}',
      };
    } catch (error) {
      return null;
    }
  }

  Future<String?> getCustomToken(Map<String, String> params) async {
    final response = await provider.postCreateCustomToken(params);
    if(response.statusCode == 200){
      return response.body['token'];
    }
    return null;
  }

  Future<UserCredential> signInWithCustomToken(String customToken) async {
    return await FirebaseAuth.instance.signInWithCustomToken(customToken);
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    Get.until((route) => Get.currentRoute == '/');
  }

  Future<void> signUp(Map params) async {
    try {
      final result = await Get.to(() => const SignUp());
      params.addAll(result);
      final response = await provider.postSignUp(params);
      if (response.statusCode != 201) {
        Get.dialog(const AlertDialog(
          title: Text('회원가입 실패'),
        ));
        return;
      }
      await FirebaseAuth.instance.signInWithCustomToken(response.body);
    } catch (e) {
      Get.dialog(const AlertDialog(
        title: Text('회원가입 실패'),
      ));
    }
  }
}
