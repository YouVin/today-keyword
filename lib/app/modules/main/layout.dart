import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/modules/main/community/view.dart';
import 'package:todaykeyword/app/modules/main/controller.dart';
import 'package:todaykeyword/app/modules/main/home/view.dart';
import 'package:todaykeyword/app/modules/main/map/controller.dart';
import 'package:todaykeyword/app/modules/main/map/view.dart';
import 'package:todaykeyword/app/modules/main/profile/view.dart';

class Layout extends GetView<LayoutController> {
  Layout({Key? key}) : super(key: key);
  final List<Widget> _widgetOptions = <Widget>[
    const Home(),
    const MapViewer(),
    const Community(),
    const Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    Get.put(LayoutController(), permanent: true);
    return controller.obx(
        (state) => Obx(
              () {
                return Scaffold(
                    floatingActionButton: controller.selectedIndex.value == 2
                        ? FloatingActionButton(
                            onPressed: () {
                              Get.toNamed('/create-post');
                            },
                            backgroundColor: Colors.white,
                            child: Icon(Icons.create, color: Colors.black),
                          )
                        : controller.selectedIndex.value == 1 ? FloatingActionButton(
                      onPressed: () {
                        Get.find<MapViewerController>().setGeolocation();
                      },
                      backgroundColor: Colors.white,
                      child: SvgPicture.asset("assets/icons/gps.svg", color: Colors.black),
                    ): null,
                    extendBody: true,
                    body: _widgetOptions[controller.selectedIndex.value],
                    bottomNavigationBar: Obx(
                      () => BottomNavigationBar(
                        backgroundColor: Colors.white,
                        type: BottomNavigationBarType.fixed,
                        currentIndex: controller.selectedIndex.value,
                        showSelectedLabels: false,
                        showUnselectedLabels: false,
                        onTap: (index) {
                          controller.selectedIndex.value = index;
                        },
                        items: [
                          BottomNavigationBarItem(
                              activeIcon: SvgPicture.asset("assets/icons/home_selected.svg",
                                  color: Colors.orange, width: 6.0.wp),
                              icon: SvgPicture.asset("assets/icons/home.svg",
                                  color: Colors.black, width: 6.0.wp),
                              label: "홈"),
                          BottomNavigationBarItem(
                              activeIcon: SvgPicture.asset("assets/icons/map_selected.svg",
                                  color: Colors.orange, width: 6.5.wp),
                              icon: SvgPicture.asset("assets/icons/map.svg",
                                  color: Colors.black, width: 6.5.wp),
                              label: "지도"),
                          BottomNavigationBarItem(
                              activeIcon: SvgPicture.asset("assets/icons/people.svg",
                                  color: Colors.orange, width: 7.7.wp),
                              icon: SvgPicture.asset("assets/icons/people.svg",
                                  color: Colors.black, width: 7.7.wp),
                              label: "커뮤니티"),
                          BottomNavigationBarItem(
                              activeIcon: SvgPicture.asset("assets/icons/profile.svg",
                                  color: Colors.orange, width: 4.9.wp),
                              icon: SvgPicture.asset("assets/icons/profile.svg",
                                  color: Colors.black, width: 4.9.wp),
                              label: "프로필"),
                        ],
                      ),
                    ));
              },
            ),
        onLoading: Scaffold(
          body: SafeArea(
              child: Center(
            child: SvgPicture.asset("assets/icons/logo_notext.svg",
                width: 20.0.wp),
          )),
        ));
  }
}

