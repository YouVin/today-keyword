import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class AlertOneButtonDialog extends StatelessWidget {
  const AlertOneButtonDialog({Key? key, required this.title, this.confirmText = "확인"}) : super(key: key);
  final String title;
  final String confirmText;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title),
          SizedBox(height: 5.0.wp,),
          ElevatedButton(onPressed: (){
            Get.back();
          }, child: Text(confirmText))
        ],
      ),
    );
  }
}
