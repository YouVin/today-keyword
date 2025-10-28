import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/main/profile/stored_post/view.dart';

class Settings extends StatelessWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(CupertinoIcons.arrow_left),
            color: Colors.black87,
          ),
          centerTitle: false,
          title: Text('Settings', style: TextStyle(color: Colors.black87)),
          backgroundColor: Colors.white,
        ),
        body: ListView(children: [
          ListView(
            shrinkWrap: true,
            padding: EdgeInsets.all(1.5.wp),
            children: [
              buildTile(
                  '연결된 계정',
                  null,
                  Row(
                    children: [
                      Text(
                        UserService().getService(),
                        style: TextStyle(
                          fontSize: 13.0.sp,
                          color: Colors.grey,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey,
                        size: 15.0.sp,
                      ),
                    ],
                  )),
              buildTile('보관', () {
                Get.to(() => const StoredPost());
              }, null),
              buildTile('정보', () {}, null),
              buildTile('고객센터', () {}, null),
              buildTile('로그아웃', () {}, null, Colors.red),
            ],
            // itemBuilder: (context, index) {

            // },
            // separatorBuilder: (context, index) => SizedBox(height: 5.0.wp,),
            // itemCount: options.length,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.5.wp),
            child: Divider(height: 3.5.wp, thickness: 0.5, color: const Color(0xff535353)),
          ),
        ]));
  }

  Widget buildTile(String title, VoidCallback? onTap, Widget? action, [Color color = Colors.black]) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 2.5.wp),
          height: 15.0.wp,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 13.0.sp, color: color),
              ),
              if (action != null) action,
            ],
          ),
        ),
      ),
    );
  }
}
