import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/controller.dart';
import 'package:todaykeyword/app/modules/main/home/create_post/input_form/controller.dart';

class InputForm extends GetView<InputFormController> {
  InputForm({Key? key}) : super(key: key);
  final createPostController = Get.find<CreatePostController>();

  @override
  Widget build(BuildContext context) {
    Get.put(InputFormController());
    return ListView(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
          child: Obx(() {
            return buildStore();
          }),
        ),
        buildFirstRow(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.0.wp),
              buildSecondRow(),
              SizedBox(height: 5.0.wp),
              buildThirdRow(),
              SizedBox(height: 5.0.wp),
              buildFourthRow(),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildStore() {
    return GestureDetector(
      onTap: () async {
        controller.selectMarker();
      },
      child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
          width: 90.0.wp,
          height: 9.0.wp,
          decoration: BoxDecoration(color: const Color(0xffffdb72).withOpacity(0.5), borderRadius: BorderRadius.circular(30.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset("assets/icons/ping.svg", width: 6.0.wp, color: const Color(0xffffdb72)),
              SizedBox(width: 2.0.wp),
              Text(
                createPostController.marker.value?.store ?? "마커 선택",
                style: TextStyle(fontSize: 14, fontWeight: createPostController.marker.value == null ? FontWeight.w700 : FontWeight.w400),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          )),
    );
  }

  Widget buildSecondRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("내용", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        SizedBox(height: 2.0.wp),
        Container(
          padding: EdgeInsets.all(3.0.wp),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2.0.wp), boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                blurRadius: 1.0.wp,
                spreadRadius: 0.7.wp,
                offset: const Offset(0, 0)),
          ]),
          child: TextFormField(
            style: const TextStyle(fontSize: 16, color: Color(0xff535353)),
            controller: controller.reviewController,
            maxLength: 500,
            maxLines: 5,
            decoration: const InputDecoration(
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                counterText: ""),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: (value) {
              controller.checkValidate();
            },
          ),
        ),
        SizedBox(
          height: 2.0.wp,
        ),
      ],
    );
  }

  Widget buildThirdRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("매장에 어울리는 키워드를 골라주세요.", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(
          height: 2.0.wp,
        ),
        Obx(
          () => controller.selectedKeywords.isNotEmpty
              ? Wrap(
                  spacing: 2.0.wp,
                  children: controller.selectedKeywords
                      .map(
                        (keyword) => Chip(
                          backgroundColor: Colors.white,
                          label: Text(
                            keyword.title,
                            style: TextStyle(
                              color: const Color(0xff535353),
                              fontWeight: FontWeight.w600,
                              fontSize: 11.0.sp,
                            ),
                          ),
                          deleteIcon: Icon(Icons.close, size: 4.0.wp, color: Color.fromRGBO(61, 62, 67, 1)),
                          deleteIconColor: Colors.white,
                          onDeleted: () => controller.selectedKeywords.remove(keyword),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0.wp),
                            side: BorderSide(
                              width: 0.5.wp,
                              color: controller.selectedKeywords[0] == keyword ? Color(0xffffdb72) : Color(0xffd3d3d3),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                )
              : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffffdb72),
                  ),
                  onPressed: () {
                    controller.openBottomSheet(_bottomSheet());
                  },
                  child: Text('키워드 선택하기'),
                ),
        ),
      ],
    );
  }

  SizedBox buildFirstRow() {
    return SizedBox(
      height: 50.0.wp,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 5.0.wp, vertical: 5.0.wp),
        scrollDirection: Axis.horizontal,
        itemCount: createPostController.croppedImages.length,
        shrinkWrap: true,
        itemBuilder: (context, index) => buildImage(Get.find<CreatePostController>().croppedImages[index]),
        separatorBuilder: (BuildContext context, int index) => SizedBox(width: 5.0.wp),
      ),
    );
  }

  Widget buildFourthRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("오늘의 매장은 어떠셨나요?", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8.0.wp),
        Center(
          child: RatingBar.builder(
            initialRating: controller.rating,
            minRating: 0.5,
            direction: Axis.horizontal,
            allowHalfRating: true,
            itemCount: 5,
            itemPadding: EdgeInsets.symmetric(horizontal: 0.2.wp),
            itemBuilder: (context, _) => const Icon(
              Icons.star_rounded,
              color: Color(0xffffdb72),
            ),
            onRatingUpdate: (rating) {
              controller.rating = rating;
            },
          ),
        ),
        SizedBox(height: 3.5.wp),
        Center(child: Text("만족스러워요!", style: TextStyle(fontSize: 11.0.sp, color: Colors.deepOrangeAccent)))
      ],
    );
  }

  Widget _bottomSheet() {
    return Padding(
      padding: EdgeInsets.all(4.0.wp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(2.0.wp),
                onTap: () {
                  if (controller.selectedKeywords.isEmpty == false) {
                    Get.back();
                  }
                },
                child: Obx(
                  () => Padding(
                    padding: EdgeInsets.all(2.0.wp),
                    child: Text("완료",
                        style: controller.selectedKeywords.isEmpty == false
                            ? TextStyle(fontSize: 4.0.wp, color: Colors.black)
                            : TextStyle(fontSize: 4.0.wp, color: Colors.grey)),
                  ),
                ),
              )
            ],
          ),
          Text(
            createPostController.marker.value?.category.title ?? "마커를 선택해주세요",
            style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.black),
          SizedBox(height: 2.0.wp),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(controller.selectedKeywords.isEmpty ? "키워드를 선택하세요" : "최대 3개 선택가능합니다", style: TextStyle(fontSize: 4.0.wp, color: Colors.grey.shade600)),
              ],
            ),
          ),
          SizedBox(height: 2.5.wp),
          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView(
                shrinkWrap: true,
                children: [
                  Obx(
                    () => Wrap(
                      spacing: 10,
                      children: controller.keywords
                          .map(
                            (keyword) => ActionChip(
                              label: Text(keyword.title,
                                  style: TextStyle(
                                      color: controller.selectedKeywords.contains(keyword) ? Color.fromRGBO(61, 62, 67, 1) : Colors.black,
                                      fontSize: 10.0.sp,
                                      fontWeight: FontWeight.w600)),
                              avatar:
                                  controller.selectedKeywords.contains(keyword) ? Icon(Icons.check, size: 4.0.wp, color: Color.fromRGBO(61, 62, 67, 1)) : null,
                              onPressed: () {
                                if (controller.selectedKeywords.contains(keyword) == false) {
                                  if (controller.selectedKeywords.length < 3) {
                                    controller.selectedKeywords.add(keyword);
                                  }
                                } else {
                                  controller.selectedKeywords.remove(keyword);
                                }
                              },
                              backgroundColor: controller.selectedKeywords.contains(keyword)
                                  ? controller.selectedKeywords[0] == keyword
                                      ? Color.fromRGBO(236, 134, 104, 0.3)
                                      : Color(0xffffdb72).withOpacity(0.3)
                                  : Colors.white,
                              shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color: controller.selectedKeywords.contains(keyword) ? Colors.transparent : Colors.grey.shade500,
                                  ),
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildImage(Uint8List image) {
    return Container(
      width: 40.0.wp,
      height: 40.0.wp,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(3.0.wp), boxShadow: [
        BoxShadow(color: Colors.grey.withOpacity(0.4), blurRadius: 1.0.wp, spreadRadius: 0.7.wp, offset: const Offset(0, 0)),
      ]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3.0.wp),
        child: Image.memory(
          image,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
