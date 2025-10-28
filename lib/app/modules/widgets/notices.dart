import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class Notices extends StatelessWidget {
  const Notices({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("알림 창입니다.", style: TextStyle(color: Colors.black)),
      ),
      body: ListView(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("알림 1"),
              Text("알림 2"),
              Text("알림 3"),
              Text("알림 4"),
              SvgPicture.asset("assets/icons/search_big.svg", width: 5.0.wp, height: 5.0.wp,),
            ],
          ),
          TextButton(onPressed: (){Get.back();}, child: Text("프로필 화면으로"))
        ]
      ),
    );
  }
}
