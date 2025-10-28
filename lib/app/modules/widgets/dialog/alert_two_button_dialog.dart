import 'package:flutter/material.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class AlertTwoButtonDialog extends StatelessWidget {
  const AlertTwoButtonDialog({Key? key, required this.title, this.confirmText = "확인", this.cancelText = "취소", required this.confirmFunction, required this.cancelFunction}) : super(key: key);
  final String title;
  final String confirmText;
  final String cancelText;
  final VoidCallback confirmFunction;
  final VoidCallback cancelFunction;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title),
        SizedBox(
          height: 5.0.wp,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
                onPressed: confirmFunction,
                child: Text(confirmText)),
            ElevatedButton(
                onPressed: cancelFunction,
                child: Text(cancelText)),
          ],
        )
      ],
    );
  }
}
