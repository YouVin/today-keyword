import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/services/firebase_auth_service.dart';

class Auth extends GetView<FirebaseAuthService> {
  const Auth({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        body: SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.0.wp, vertical: 5.0.wp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  'assets/icons/logo.svg',
                  width: 30.0.wp,
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  'SNS 계정으로 간편 가입하기',
                  style: TextStyle(fontSize: 9.0.sp, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 2.0.wp,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 3,
                    fixedSize: Size(90.0.wp, 10.0.wp),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2.0.wp)),
                  ),
                  onPressed: () {
                    controller.signIn(Service.google);
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/google.png',
                        height: 5.0.wp,
                        width: 5.0.wp,
                      ),
                      Expanded(
                        child: Text(
                          '구글 로그인',
                          style: TextStyle(
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 1.5.wp,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    elevation: 3,
                    fixedSize: Size(90.0.wp, 10.0.wp),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2.0.wp)),
                  ),
                  onPressed: () {
                    controller.signIn(Service.kakao);
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/kakao.png',
                        height: 5.0.wp,
                        width: 5.0.wp,
                      ),
                      Expanded(
                        child: Text(
                          '카카오 로그인',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 11.0.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 1.5.wp,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    elevation: 3,
                    fixedSize: Size(90.0.wp, 10.0.wp),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2.0.wp)),
                  ),
                  onPressed: () {
                    controller.signIn(Service.apple);
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/apple.png',
                        height: 5.0.wp,
                        width: 5.0.wp,
                        color: Colors.white,
                      ),
                      Expanded(
                        child: Text(
                          '애플 로그인',
                          style: TextStyle(
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.0.wp,),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 3.0.wp, vertical: 1.0.wp),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5.0.wp), border: Border.all(color: Colors.grey)),
                    child: Text('로그인에 어려움이 있나요?', style: TextStyle(color: Colors.grey, fontSize: 9.0.sp,),),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
