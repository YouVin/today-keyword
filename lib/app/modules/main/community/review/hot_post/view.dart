import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class HotPost extends StatelessWidget {
  const HotPost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("인기게시글", style: TextStyle(fontSize: 19.0)),
        leading: IconButton(
          icon: Icon(Icons.keyboard_arrow_left, size: 6.5.wp),
          onPressed: (){
            Get.back();
          },
        )
      )
    );
  }
}
