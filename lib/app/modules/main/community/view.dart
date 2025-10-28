import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/community/controller.dart';
import 'package:todaykeyword/app/modules/main/community/review/view.dart';
import 'package:todaykeyword/app/modules/main/community/search/view.dart';

class Community extends GetView<CommunityController> {
  const Community({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(CommunityController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Community"),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 2.5.wp),
            child: IconButton(
              onPressed: () {
                Get.to(() => const Search());
              },
              icon: SvgPicture.asset(
                "assets/icons/search.svg",
                width: 5.0.wp,
                height: 5.0.wp,
              ),
            ),
          ),
        ],
        centerTitle: false,
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 9.0.wp,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
              scrollDirection: Axis.horizontal,
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xffd3d3d3),
                  child: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset("assets/icons/slider.svg",
                        color: Colors.black, width: 4.5.wp),
                  ),
                ),
                SizedBox(width: 2.0.wp),
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      controller.boardIndex.value = 0;
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.0.wp),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.0.wp),
                        color: controller.boardIndex.value == 0
                            ? Colors.black87
                            : const Color(0xffd3d3d3),
                      ),
                      child: Text("😋 리뷰",
                          style: TextStyle(
                              fontSize: 12.0.sp,
                              color: controller.boardIndex.value == 0
                                  ? Colors.white
                                  : Colors.black)),
                    ),
                  ),
                ),
                SizedBox(width: 2.0.wp),
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      controller.boardIndex.value = 1;
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.0.wp),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7.0.wp),
                        color: controller.boardIndex.value == 1
                            ? Colors.black87
                            : const Color(0xffd3d3d3),
                      ),
                      child: Text("📝 자유게시판",
                          style: TextStyle(
                              fontSize: 12.0.sp,
                              color: controller.boardIndex.value == 1
                                  ? Colors.white
                                  : Colors.black)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IndexedStack(
            index: controller.boardIndex.value,
            children: [Review()],
          ),
        ],
      ),
    );
  }
}
