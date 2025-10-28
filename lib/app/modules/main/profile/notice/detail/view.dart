import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoticeDatail extends StatelessWidget {
  const NoticeDatail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.keyboard_arrow_left),
          color: Colors.black87,
        ),
      ),
    );
  }
}
