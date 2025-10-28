import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/modules/main/map/controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MapViewer extends GetView<MapViewerController> {
  const MapViewer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(MapViewerController());
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Stack(
        children: [
          WebView(
            initialUrl: 'https://today-keyword-dev.herokuapp.com/map',
            onWebViewCreated: (WebViewController webViewController) {
              controller.webViewController = webViewController;
              print('✅ 컨트롤러 연결완료');
            },
            onPageFinished: (String url) async {
              print('✅ 페이지 연결 완료: $url');
              await controller.getMarkers();
              print('✅ 마커 표시 완료: $url');
            },
            javascriptMode: JavascriptMode.unrestricted,
            javascriptChannels: <JavascriptChannel>[
              _scriptJavascriptChannel(context),
              _createMarker(context),
            ].toSet(),
          ),
          Positioned(
            top: 5.0.wp,
            left: 5.0.wp,
            right: 5.0.wp,
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      buildSearch(),
                      SizedBox(
                        height: 2.0.wp,
                      ),
                      buildSearchResult(),
                    ],
                  ),
                  SizedBox(
                    width: 3.0.wp,
                  ),
                  Column(
                    children: [
                      openFilter(),
                      SizedBox(
                        height: 3.0.wp,
                      ),
                      Obx(() {
                        if (controller.locateInfo.value != null) {
                          return GestureDetector(
                            onTap: () {
                              final latController = TextEditingController(text: controller.locateInfo.value!["latitude"].toString());
                              final lngController = TextEditingController(text: controller.locateInfo.value!["longitude"].toString());
                              final categoryController = TextEditingController();
                              final storeController = TextEditingController();
                              final addressController = TextEditingController(text: controller.locateInfo.value!["htmlAddresses"][0]);
                              Get.dialog(Dialog(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
                                  height: 65.0.wp,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Text("위도"),
                                              SizedBox(
                                                width: 2.0.wp,
                                              ),
                                              Expanded(
                                                  child: TextFormField(
                                                controller: latController,
                                              )),
                                              Text("경도"),
                                              SizedBox(
                                                width: 2.0.wp,
                                              ),
                                              Expanded(
                                                  child: TextFormField(
                                                controller: lngController,
                                              )),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("카테고리"),
                                              SizedBox(
                                                width: 2.0.wp,
                                              ),
                                              Expanded(
                                                  child: TextFormField(
                                                controller: categoryController,
                                              )),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("가게명"),
                                              SizedBox(
                                                width: 2.0.wp,
                                              ),
                                              Expanded(
                                                  child: TextFormField(
                                                controller: storeController,
                                              )),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text("주소"),
                                              SizedBox(
                                                width: 2.0.wp,
                                              ),
                                              Expanded(
                                                  child: TextFormField(
                                                controller: addressController,
                                              )),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ElevatedButton(
                                              onPressed: () {
                                                Get.back();
                                                controller.createMarker(latController.text, lngController.text, categoryController.text, storeController.text,
                                                    addressController.text);
                                              },
                                              child: Text("생성")),
                                          SizedBox(
                                            width: 5.0.wp,
                                          ),
                                          ElevatedButton(
                                              onPressed: () {
                                                Get.back();
                                              },
                                              child: Text("아니오")),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 1.0.wp,
                                  ),
                                ],
                              ),
                              width: 10.0.wp,
                              height: 10.0.wp,
                              child: const Icon(Icons.location_on),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchResult() {
    return GetBuilder<MapViewerController>(
      builder: (controller) => Visibility(
        visible: controller.textEditingController.value.text.isEmpty ? false : true,
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3.0.wp),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 2.0.wp,
                ),
              ],
              color: Colors.white),
          width: 75.0.wp,
          height: 50.0.wp,
          child: Obx(
            () {
              switch (controller.searchState.value) {
                case StateValue.loading:
                  return const Center(
                    child: CupertinoActivityIndicator(),
                  );
                case StateValue.empty:
                  return Center(
                    child: Text(
                      '검색 결과가 없습니다.',
                      style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.w500),
                    ),
                  );
                case StateValue.success:
                  return Scrollbar(
                      thumbVisibility: true,
                    child: ListView.separated(
                      itemCount: controller.markers.length,
                      itemBuilder: (context, index) => ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.place,
                          color: Colors.grey,
                          size: 5.0.wp,
                        ),
                        title: Text(
                          controller.markers[index].store,
                          style: TextStyle(
                            fontSize: 13.0.sp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      separatorBuilder: (context, index) => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
                        child: const Divider(
                          height: 1,
                          thickness: 0.2,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                case StateValue.error:
                  return Center(
                    child: Text(
                      "에러가 발생하였습니다.",
                      style: TextStyle(fontSize: 13.0.sp, fontWeight: FontWeight.w500),
                    ),
                  );
                case StateValue.none:
                default:
                  return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }

  Container buildSearch() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.0.wp),
      width: 75.0.wp,
      height: 12.0.wp,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3.0.wp),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2.0.wp,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
              controller: Get.find<MapViewerController>().textEditingController,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                hintText: '강남대 근처 가게명을 검색해보세요!',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 11.0.sp, fontWeight: FontWeight.bold),
                suffixIcon: SvgPicture.asset(
                  "assets/icons/search.svg",
                ),
                suffixIconConstraints: BoxConstraints(
                    maxHeight: 15.0.sp,
                    maxWidth: 15.0.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget openFilter() {
    return Container(
      alignment: Alignment.center,
      height: 12.0.wp,
      width: 12.0.wp,
      decoration: BoxDecoration(
        color: Color(0xffFDC500),
        borderRadius: BorderRadius.circular(3.0.wp),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 1.0.wp,
          ),
        ],
      ),
      child: IconButton(
        onPressed: () {
          _bottomSheet();
        },
        icon: SvgPicture.asset("assets/icons/menu.svg", width: 5.0.wp),
      ),
    );
  }

  Future _bottomSheet() {
    return Get.bottomSheet(
      Stack(
        children: [
          Positioned(
            top: 45.0.hp,
            right: 3.0.wp,
            child: GestureDetector(
              child: Icon(Icons.cancel, color: Colors.white),
              onTap: (() {
                Get.back();
              }),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.5,
            maxChildSize: 1.0,
            builder: (context, scrollController) => SingleChildScrollView(
              controller: scrollController,
              child: Container(
                height: 100.0.hp,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(5.0.wp), topLeft: Radius.circular(5.0.wp)), color: Colors.white),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          height: 5,
                          width: Get.width / 4,
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 3.0.wp,
                      ),
                      Expanded(
                        child: ListView(
                          controller: scrollController,
                          shrinkWrap: true,
                          children: [
                            Text(
                              '카테고리',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 1.0.wp),
                            Obx(
                              () => Wrap(
                                spacing: 10,
                                children: controller.category
                                    .map(
                                      (keyword) => ActionChip(
                                        backgroundColor: Colors.white,
                                        label: Text(
                                          keyword,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: controller.selectedKeywords.contains(keyword) ? Color(0xffFF8515) : Color(0xff686868),
                                          ),
                                        ),
                                        avatar:
                                            controller.selectedKeywords.contains(keyword) ? Icon(Icons.check, size: 4.0.wp, color: Color(0xffFF8515)) : null,
                                        onPressed: () {
                                          if (controller.selectedKeywords.contains(keyword) == false) {
                                            if (controller.selectedKeywords.length < 3) {
                                              controller.selectedKeywords.add(keyword);
                                            }
                                          } else {
                                            controller.selectedKeywords.remove(keyword);
                                          }
                                        },
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              color: controller.selectedKeywords.contains(keyword) ? Color(0xffFF8515) : Color(0xff686868),
                                            ),
                                            borderRadius: BorderRadius.circular(20)),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                            SizedBox(height: 1.0.wp),
                            Text(
                              '하위 카테고리',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 1.0.wp,
                            ),
                            Obx(
                              () => Wrap(
                                spacing: 10,
                                children: controller.lowcategory
                                    .map(
                                      (keyword) => ActionChip(
                                        backgroundColor: Colors.white,
                                        label: Text(
                                          keyword,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: controller.selectedKeywords.contains(keyword) ? Color(0xff279301) : Color(0xff686868),
                                          ),
                                        ),
                                        avatar:
                                            controller.selectedKeywords.contains(keyword) ? Icon(Icons.check, size: 4.0.wp, color: Color(0xff279301)) : null,
                                        onPressed: () {
                                          if (controller.selectedKeywords.contains(keyword) == false) {
                                            if (controller.selectedKeywords.length < 3) {
                                              controller.selectedKeywords.add(keyword);
                                            }
                                          } else {
                                            controller.selectedKeywords.remove(keyword);
                                          }
                                        },
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              color: controller.selectedKeywords.contains(keyword) ? Color(0xff279301) : Color(0xff686868),
                                            ),
                                            borderRadius: BorderRadius.circular(20)),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                            SizedBox(height: 1.0.wp),
                            Text(
                              '키워드',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 1.0.wp,
                            ),
                            Obx(
                              () => Wrap(
                                spacing: 10,
                                children: controller.keywordlist
                                    .map(
                                      (keyword) => ActionChip(
                                        backgroundColor: Colors.white,
                                        label: Text(
                                          keyword,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: controller.selectedKeywords.contains(keyword) ? Color(0xff1075D2) : Color(0xff686868),
                                          ),
                                        ),
                                        avatar:
                                            controller.selectedKeywords.contains(keyword) ? Icon(Icons.check, size: 4.0.wp, color: Color(0xff1075D2)) : null,
                                        onPressed: () {
                                          if (controller.selectedKeywords.contains(keyword) == false) {
                                            if (controller.selectedKeywords.length < 3) {
                                              controller.selectedKeywords.add(keyword);
                                            }
                                          } else {
                                            controller.selectedKeywords.remove(keyword);
                                          }
                                        },
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              color: controller.selectedKeywords.contains(keyword) ? Color(0xff1075D2) : Color(0xff686868),
                                            ),
                                            borderRadius: BorderRadius.circular(20)),
                                      ),
                                    )
                                    .toList(),
                              ),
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
        ],
      ),
      isScrollControlled: true,
    );
  }

  JavascriptChannel _createMarker(BuildContext context) {
    return JavascriptChannel(
        name: 'createMarker',
        onMessageReceived: (JavascriptMessage message) async {
          if (message.message.toString() == "false") {
            controller.locateInfo.value = null;
            return;
          }
          controller.locateInfo.value = Map<String, dynamic>.from(jsonDecode(message.message.toString()));
        });
  }

  JavascriptChannel _scriptJavascriptChannel(BuildContext context) {
    return JavascriptChannel(
        name: 'markerCallBack',
        onMessageReceived: (JavascriptMessage message) async {
          Map<String, dynamic> locate = Map<String, dynamic>.from(jsonDecode(message.message.toString()));
          MarkerModel markerModel = MarkerModel.fromJson(locate['markerInfo']);
          await controller.getPostsFromMarker(markerModel);
          if (Get.isBottomSheetOpen == false) {
            Get.bottomSheet(
              Stack(
                children: [
                  Positioned(
                    top: 45.0.hp,
                    right: 3.0.wp,
                    child: GestureDetector(
                      child: Icon(
                        Icons.cancel,
                        color: Colors.white,
                      ),
                      onTap: (() {
                        Get.back();
                      }),
                    ),
                  ),
                  DraggableScrollableSheet(
                    initialChildSize: 0.5,
                    minChildSize: 0.5,
                    maxChildSize: 1.0,
                    builder: (context, scrollController) => Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topRight: Radius.circular(5.0.wp), topLeft: Radius.circular(5.0.wp)), color: Colors.white),
                      padding: EdgeInsets.all(2.0.wp),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: 5,
                                    width: Get.width / 4,
                                    decoration: BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 13.0.wp,
                                  ),
                                  GestureDetector(
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.auto_fix_normal_rounded,
                                          color: Colors.grey,
                                          size: 3.0.wp,
                                        ),
                                        Text(
                                          '정보 수정 제안',
                                          //'위도: ${markerModel.position.lat}, 경도 ${markerModel.position.lng}',
                                          style: TextStyle(fontWeight: FontWeight.normal, fontSize: 7.0.sp),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8.0.wp,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 25.0.wp,
                                    height: 25.0.wp,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(2.0.wp),
                                      child: Image(
                                        image: AssetImage('lib/app/data/assets/img/cafe1.jpg'),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3.0.wp,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${markerModel.store}',
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                      SizedBox(
                                        height: 0.5.wp,
                                      ),
                                      Text(
                                        '식당 | 한식, 분식',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      SizedBox(
                                        height: 0.5.wp,
                                      ),
                                      Row(
                                        children: [
                                          RatingBarIndicator(
                                            rating: 4.5,
                                            itemBuilder: (context, index) => const Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                            ),
                                            itemCount: 1,
                                            itemSize: 14.0.sp,
                                          ),
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text('4.5', style: TextStyle(fontSize: 14)),
                                          Text(
                                            '/5',
                                            style: TextStyle(color: Colors.grey, fontSize: 14),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 0.5.wp,
                                      ),
                                      Text(
                                        '리뷰 44개',
                                        style: TextStyle(color: Colors.grey, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 1.0.wp,
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0.0, 7.0, 0.0, 7.0),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.place,
                                    ),
                                    SizedBox(
                                      width: 1.0.wp,
                                    ),
                                    Text(
                                      '${markerModel.address}',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0.0, 7.0, 0.0, 7.0),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.query_builder,
                                    ),
                                    SizedBox(
                                      width: 1.0.wp,
                                    ),
                                    Text(
                                      controller.listname[1],
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0.0, 7.0, 0.0, 7.0),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.report_gmailerrorred,
                                    ),
                                    SizedBox(
                                      width: 1.0.wp,
                                    ),
                                    Text(
                                      controller.listname[2],
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                              Stack(
                                children: [
                                  Positioned(
                                      bottom: -2.0.wp,
                                      right: 0.5.wp,
                                      child: TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          '더보기',
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      )),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(0.0, 7.0, 0.0, 7.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(controller.listname[3], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                        SizedBox(
                                          height: 1.0.wp,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                controller.listname[4],
                                                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xff4F4F4F), fontSize: 12),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0.0, 7.0, 0.0, 7.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '리뷰',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                    GestureDetector(
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.auto_fix_normal_rounded,
                                            size: 10,
                                          ),
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text(
                                            '작성하기',
                                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                      onTap: () {
                                        Get.toNamed('/create-post');
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 3.0.wp,
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage('lib/app/data/assets/img/restaurant1.jpg'),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(width: 1.0.wp),
                                          Text(
                                            controller.username[0],
                                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text(
                                            '강남대학교',
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 1.0.wp,
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text(
                                            '후기 5 | 별점평균 4.8 | 2022.10.29',
                                            style: TextStyle(
                                              fontSize: 9,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
                                ],
                              ),
                              SizedBox(
                                height: 1.0.wp,
                              ),
                              Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFDB72),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(12.0, 3.0, 12.0, 3.0),
                                      child: Text(
                                        '매장이 청결한',
                                        style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 1.0.wp,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFDB72),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(12.0, 3.0, 12.0, 3.0),
                                      child: Text(
                                        '매장이 청결함',
                                        style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 3.0.wp,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 20.0.wp,
                                    width: 20.0.wp,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: Image.asset('lib/app/data/assets/img/cafe1.jpg'),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.0.wp,
                                  ),
                                  Expanded(
                                    child: Text(
                                      controller.review[0],
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  RatingBarIndicator(
                                    rating: 1.0,
                                    itemBuilder: (context, index) => const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    itemCount: 1,
                                    itemSize: 12.0.sp,
                                  ),
                                  SizedBox(
                                    width: 1.0.wp,
                                  ),
                                  Text('4.5', style: TextStyle(fontSize: 10)),
                                  Text(
                                    '/5',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3.0.wp,
                                  ),
                                  Text(
                                    '6명이 좋아합니다.',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Spacer(),
                                  IconButton(
                                    iconSize: 18,
                                    onPressed: () {},
                                    icon: Icon(Icons.favorite),
                                    color: Colors.red,
                                  ),
                                  IconButton(
                                    iconSize: 18,
                                    onPressed: () {},
                                    icon: Icon(Icons.bookmark_outline_rounded),
                                  ),
                                ],
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage('lib/app/data/assets/img/restaurant2.jpg'),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(width: 1.0.wp),
                                          Text(
                                            controller.username[1],
                                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text(
                                            '강남대학교',
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 1.0.wp,
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 1.0.wp,
                                          ),
                                          Text(
                                            '후기 5 | 별점평균 4.8 | 2022.10.29',
                                            style: TextStyle(
                                              fontSize: 9,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
                                ],
                              ),
                              SizedBox(
                                height: 1.0.wp,
                              ),
                              Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFDB72),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(12.0, 3.0, 12.0, 3.0),
                                      child: Text(
                                        '매장이 더러운',
                                        style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 1.0.wp,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFDB72),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(12.0, 3.0, 12.0, 3.0),
                                      child: Text(
                                        '경악스러운',
                                        style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 3.0.wp,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 20.0.wp,
                                    width: 20.0.wp,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: Image.asset('lib/app/data/assets/img/cafe1.jpg'),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.0.wp,
                                  ),
                                  Expanded(
                                    child: Text(
                                      controller.review[1],
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  RatingBarIndicator(
                                    rating: 1.0,
                                    itemBuilder: (context, index) => const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    itemCount: 1,
                                    itemSize: 12.0.sp,
                                  ),
                                  SizedBox(
                                    width: 1.0.wp,
                                  ),
                                  Text('2.5', style: TextStyle(fontSize: 10)),
                                  Text(
                                    '/5',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3.0.wp,
                                  ),
                                  Text(
                                    '18명이 좋아합니다.',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Spacer(),
                                  IconButton(
                                    iconSize: 18,
                                    onPressed: () {},
                                    icon: Icon(Icons.favorite),
                                    color: Colors.red,
                                  ),
                                  IconButton(
                                    iconSize: 18,
                                    onPressed: () {},
                                    icon: Icon(Icons.bookmark_outline_rounded),
                                  ),
                                ],
                              ),
                              Divider(
                                height: 1,
                                thickness: 1,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              isScrollControlled: true,
              //ignoreSafeArea: true,
              //isDismissible: true,
            );
          }
        });
  }
}
