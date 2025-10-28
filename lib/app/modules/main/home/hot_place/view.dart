import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/home/hot_place/controller.dart';

class HotPlace extends GetView<HotPlaceController> {
  const HotPlace({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(HotPlaceController());
    controller.fetch();
    return Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          controller: controller.scrollController,
          slivers: [
            buildAppBar(),
            SliverToBoxAdapter(
                child: SizedBox(
              height: 5.0.wp,
            )),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) => Column(
                  children: [
                    SizedBox(
                      height: 50.0.wp,
                      child: Stack(
                        children: [
                          Positioned(
                            right: 5.0.wp,
                            child: Container(
                                width: 70.0.wp,
                                height: 50.0.wp,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.4),
                                        blurRadius: 10.0.wp,
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(2.0.wp)),
                                child: Padding(
                                  padding: EdgeInsets.only(top: 8.0.wp, left: 25.0.wp, right: 2.0.wp),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text("란호의 스프", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                          SizedBox(height: 5.0.wp),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(Icons.restaurant, size: 14),
                                                  SizedBox(
                                                    width: 1.0.wp,
                                                  ),
                                                  Text("식당 | 양식", style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                                                ],
                                              ),
                                              SizedBox(height: 0.5.wp),
                                              Row(
                                                children: [
                                                  const Icon(Icons.info_outline, size: 14),
                                                  SizedBox(
                                                    width: 1.0.wp,
                                                  ),
                                                  Text("파스타가 맛있는 집", style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                                                ],
                                              ),
                                              SizedBox(height: 0.5.wp),
                                              Row(
                                                children: [
                                                  const Icon(Icons.pin_drop, size: 14),
                                                  SizedBox(
                                                    width: 1.0.wp,
                                                  ),
                                                  Text("강남대학교 이공관 냉장고", style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                                                ],
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5.0.wp),
                                          Container(
                                              padding: EdgeInsets.symmetric(horizontal: 3.0.wp, vertical: 1.5.wp),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: const Color(0xffffdb72),
                                                borderRadius: BorderRadius.circular(1.5.wp),
                                              ),
                                              child: const Text(
                                                "매장이 청결한",
                                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                )),
                          ),
                          Positioned(
                            left: 5.0.wp,
                            top: 5.0.wp,
                            child: Container(
                              width: 40.0.wp,
                              height: 40.0.wp,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(2.5.wp),
                                child: Image.asset("assets/images/soup.jpg"),
                              ),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(2.5.wp), boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 1.0.wp,
                                  spreadRadius: 1.0.wp,
                                )
                              ]),
                            ),
                          ),
                          Positioned(
                              left: 4.5.wp,
                              bottom: 20,
                              child: Row(
                                children: [
                                  Icon(Icons.star, color: Color(0xffffdb72), size: 24),
                                  SizedBox(width: 1.0.wp),
                                  Text("4.5", style: TextStyle(fontSize: 14, color: Color(0xffffdb72))),
                                ],
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5.0.wp,
                    )
                  ],
                ),
                childCount: 10,
              ),
            ),
          ],
        ));
  }

  Obx buildAppBar() {
    return Obx(
      () => SliverAppBar(
        pinned: true,
        centerTitle: false,
        title: controller.isSliverAppBarExpanded.value
            ? null
            : const Text(
                "금주의 핫플레이스",
              ),
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 10.0.wp),
          onPressed: () {
            Get.back();
          },
        ),
        expandedHeight: 45.0.wp,
        flexibleSpace: FlexibleSpaceBar(
          centerTitle: false,
          background: Hero(
            tag: 'hot-place',
            child: Material(
              color: const Color(0xfffdc500),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0.wp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "금주의\n핫플레이스",
                          style: TextStyle(
                            fontSize: 24.0.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          height: 5.0.wp,
                        ),
                      ],
                    )),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SvgPicture.asset(
                            "assets/icons/heart_ping.svg",
                            width: 20.0.wp,
                          ),
                          SizedBox(
                            height: 3.0.wp,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
