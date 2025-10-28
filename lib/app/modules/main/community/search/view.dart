import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/community/search/controller.dart';
import 'package:todaykeyword/app/modules/post/large/view.dart';

class Search extends GetView<SearchController> {
  const Search({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(SearchController());
    return Scaffold(
      backgroundColor: CupertinoColors.extraLightBackgroundGray,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 3.0.wp),
            decoration: BoxDecoration(
              color: CupertinoColors.tertiarySystemFill,
              borderRadius: BorderRadius.circular(2.0.wp),
            ),
            child: Obx(
              () => TextFormField(
                onFieldSubmitted: (value) {
                  controller.search(value);
                },
                controller: controller.textEditingController,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  hintText: '리뷰를 검색해주세요',
                  hintStyle: TextStyle(
                    color: CupertinoColors.secondaryLabel,
                    fontSize: 13.0.sp,
                  ),
                  suffixIcon: controller.isEmpty.value
                      ? null
                      : GestureDetector(
                          onTap: () {
                            controller.textEditingController.clear();
                          },
                          child: Icon(
                            CupertinoIcons.xmark_circle_fill,
                            color: CupertinoColors.secondaryLabel,
                            size: 15.0.sp,
                          ),
                        ),
                  prefixIcon: SvgPicture.asset(
                    "assets/icons/search.svg",
                    color: CupertinoColors.secondaryLabel,
                    alignment: Alignment.centerLeft,
                  ),
                  prefixIconConstraints: BoxConstraints(
                    maxHeight: 15.0.sp,
                    maxWidth: 8.0.wp,
                  ),
                  suffixIconConstraints: BoxConstraints(
                    maxHeight: 15.0.sp,
                    maxWidth: 5.0.wp,
                  ),
                ),
              ),
            ),
          ),
        ),
        titleSpacing: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 5.0.wp),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                Get.back();
              },
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  '취소',
                  style: TextStyle(color: Colors.black, fontSize: 13.0.sp),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Material(
        color: Colors.white,
        child: Obx(
          () => ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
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
        ),
      ),
    );
  }
}
