import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/profile/notice/detail/view.dart';

class Notice extends StatelessWidget {
  const Notice({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        // title: Text("공지사항", style: TextStyle(fontSize: 11.0.sp)),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.keyboard_arrow_left),
          color: Colors.black87,
        ),
      ),

      body: ListView.separated(
          padding: EdgeInsets.all(3.5.wp),
          itemBuilder: (BuildContext context, int index) {
            return Container(
              height: 17.0.wp,
              padding:
                  EdgeInsets.symmetric(horizontal: 5.0.wp, vertical: 2.0.wp),
              decoration: BoxDecoration(
                color: index % 2 == 1
                    ? Color(0xffffa9b0).withOpacity(0.3)
                    : Color(0xffffe13c).withOpacity(0.3),
                borderRadius: BorderRadius.circular(1.5.wp),
                border: Border.all(
                    color:
                        index % 2 == 1 ? Color(0xffffa9b0) : Color(0xffffe13c),
                    width: 0.4.wp),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("공지사항 타이틀",
                          style: TextStyle(
                            color: Color(0xff535353),
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5.sp,
                          )),
                      Text("공지사항의 부제목",
                          style: TextStyle(
                            color: Color(0xff535353),
                            fontWeight: FontWeight.w400,
                          ))
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      Get.to(NoticeDatail());
                    },
                    icon: Icon(
                      Icons.insert_link,
                      size: 7.0.wp,
                      color: Color(0xff535353),
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(
              height: 3.5.wp,
            );
          },
          itemCount: 5), // 아이템 수는 서버에 등록된 공지사항읙 개수
    );
  }
}
