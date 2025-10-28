import 'package:flutter/material.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class DialogLayout extends StatelessWidget {
  const DialogLayout({Key? key, required this.content}) : super(key: key);
  final Widget content;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      contentPadding: EdgeInsets.symmetric(horizontal: 2.5.wp, vertical: 5.0.wp),
      content: content
    );
  }
}
