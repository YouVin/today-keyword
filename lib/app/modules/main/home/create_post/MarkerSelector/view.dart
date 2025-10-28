import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/MarkerSelector/controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MarkerSelector extends GetView<MarkerSelectorController> {
  const MarkerSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(MarkerSelectorController());
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: WebView(
          initialUrl: 'https://today-keyword-dev.herokuapp.com/map',
          onWebViewCreated: (WebViewController webViewController) {
            controller.webViewController = webViewController;
            print('✅ 컨트롤러 연결완료');
          },
          onPageFinished: (String url) async {
            print('✅ 페이지 연결 완료: $url');
            await controller.getMarkers();
            print('✅ 마커 표시 완료: $url');
          },
          javascriptMode: JavascriptMode.unrestricted,
          javascriptChannels: <JavascriptChannel>[
            _scriptJavascriptChannel(context),
          ].toSet(),
        ),
      ),
    );
  }

  JavascriptChannel _scriptJavascriptChannel(BuildContext context) {
    return JavascriptChannel(
      name: 'markerCallBack',
      onMessageReceived: (JavascriptMessage message) async {
        Map<String, dynamic> locate = Map<String, dynamic>.from(jsonDecode(message.message.toString()));
        MarkerModel markerModel = MarkerModel.fromJson(locate['markerInfo']);
        await controller.getPostsFromMarker(markerModel);
        if (Get.isBottomSheetOpen == false) {
          Get.bottomSheet(
            BottomSheet(
              constraints: BoxConstraints(
                minHeight: 20.0.wp,
                minWidth: 100.0.wp,
              ),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topRight: Radius.circular(20), topLeft: Radius.circular(20))),
              onClosing: () {},
              builder: (context) => Container(
                padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
                height: 30.0.hp,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      markerModel.category.title,
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.0.sp, color: Colors.orange),
                    ),
                    Text(
                      markerModel.store,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.0.sp),
                    ),
                    Text(
                      markerModel.address,
                      style: TextStyle(fontSize: 13.0.sp),
                    ),
                    SizedBox(height: 5.0.wp,),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black
                        ),
                        onPressed: (){
                          Get.back();
                          Get.back(result: markerModel);
                        }, child: Text('선택', style: TextStyle(fontSize: 11.0.sp, color: Colors.white),)),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
