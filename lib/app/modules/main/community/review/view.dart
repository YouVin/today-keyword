import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/community/review/controller.dart';
import 'package:todaykeyword/app/modules/main/community/review/hot_post/view.dart';
import 'package:todaykeyword/app/modules/post/large/view.dart';

class Review extends GetView<ReviewController> {
  Review({Key? key}) : super(key: key);

  final titleStyle = TextStyle(
    fontSize: 13.0.sp,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    Get.put(ReviewController());

    return Column(
      children: [
        SizedBox(
          height: 5.0.wp,
        ),
        buildHotPost(),
        SizedBox(
          height: 5.0.wp,
        ),
        Container(
          width: double.infinity,
          height: 2.5.wp,
          decoration: const BoxDecoration(
            color: Color(0xffE3E3E3),
          ),
        ),
        buildFeed(),
      ],
    );
  }

  Widget buildHotPost() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: (){
          Get.to(HotPost());
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 5.0.wp, vertical: 5.0.wp),
          height: 35.0.wp,
          decoration: BoxDecoration(
            color: const Color(0xffE3E3E3),
            borderRadius: BorderRadius.circular(4.0.wp),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "리뷰에 대한\n인기게시글을 확인해보세요",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.0.sp,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_right, size: 7.0.wp),
                ],
              ),
              hotThumbs(),
            ],
          ),
        ),
      ),
    );
  }

  Widget hotThumbs() {
    return Row(
        children: controller.thumbList
            .map(
              (item) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.0.wp),
                child: SizedBox(
                  width: 8.5.wp,
                  height: 8.5.wp,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.0.wp),
                    child: Image.asset(item),
                  ),
                ),
              ),
            )
            .toList());
  }

  Widget buildFeed() {
    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) => const Divider(
          thickness: 2,
          color: Color(0xffE3E3E3),
        ),
        itemBuilder: (context, index) => Obx(
          () => PostLarge(
            imageSize: 100.0.wp,
            postModel: controller.posts[index],
          ),
        ),
        itemCount: controller.posts.length,
      ),
    );
  }

  void fetch(){
    controller.fetch();
  }
}
