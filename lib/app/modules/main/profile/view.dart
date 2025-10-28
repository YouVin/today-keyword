import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/main/profile/controller.dart';
import 'package:todaykeyword/app/modules/main/profile/settings/view.dart';
import 'package:todaykeyword/app/modules/post/detail/view.dart';

class Profile extends GetView<ProfileController> {
  const Profile({Key? key}) : super(key: key);

  Widget _tabMenu() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withOpacity(0.4),
          ),
        ),
      ),
      child: TabBar(
        onTap: (value) => controller.changeTab(value),
        controller: controller.tabController,
        indicatorColor: Colors.black,
        indicatorWeight: 1,
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 2.0.wp),
            child: Column(
              children: [
                SvgPicture.asset("assets/icons/grid.svg",
                    width: 4.0.wp, color: Colors.black),
                SizedBox(
                  height: 1.5.wp,
                ),
                Text(
                  '게시글',
                  style: TextStyle(fontSize: 9.0.sp),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 2.0.wp),
            child: Column(
              children: [
                SvgPicture.asset("assets/icons/bookmark.svg",
                    width: 4.0.wp, color: Colors.black),
                SizedBox(
                  height: 1.5.wp,
                ),
                Text(
                  '북마크',
                  style: TextStyle(fontSize: 9.0.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profile"),
        actions: <Widget>[
          IconButton(
            padding: EdgeInsets.only(right: 4.0.wp), // 패딩 설정
            icon: Icon(Icons.more_horiz, color: Colors.black, size: 6.5.wp),
            onPressed: () {
              Get.to(() => Settings());
            },
            constraints: BoxConstraints(),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(UserService().user.avatar!),
                      radius: 7.5.wp,
                    ),
                    SizedBox(
                      width: 5.0.wp,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(UserService().user.nickname,
                            style: TextStyle(
                                fontSize: 11.0.sp,
                                fontWeight: FontWeight.bold)),
                        Text(UserService().user.name,
                            style: TextStyle(fontSize: 11.0.sp)),
                        SizedBox(
                          height: 1.0.wp,
                        ),
                        Text('강남대학교',
                            style: TextStyle(
                                fontSize: 9.0.sp, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 5.0.wp),
          _tabMenu(),
          GetBuilder<ProfileController>(builder: (controller) {
            if (controller.tabController.index == 0) {
              return GridView.builder(
                padding: EdgeInsets.all(4.0.wp),
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 3.0.wp,
                  crossAxisSpacing: 3.0.wp,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () {
                    Get.to(() => PostDetail(
                          heroTag: '',
                          postModelId: controller.posts[index].id,
                        ));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0.wp),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 1.5.wp,
                              spreadRadius: 1.0.wp),
                        ]),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.0.wp),
                      child: Image.network(
                        storage + controller.posts[index].imageUrls!.first,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                itemCount: controller.posts.length,
              );
            } else {
              return GridView.builder(
                padding: EdgeInsets.all(4.0.wp),
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 3.0.wp,
                  crossAxisSpacing: 3.0.wp,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () {
                    Get.to(() => PostDetail(
                        heroTag: '',
                        postModelId: controller.bookmarks[index].id));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0.wp),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 1.5.wp,
                              spreadRadius: 1.0.wp,
                              offset: Offset(0, 0)),
                        ]),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.0.wp),
                      child: Image.network(
                        storage + controller.bookmarks[index].imageUrls!.first,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                itemCount: controller.bookmarks.length,
              );
            }
          })
        ],
      ),
    );
  }
}
