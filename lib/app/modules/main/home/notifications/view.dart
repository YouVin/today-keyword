import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/modules/main/home/notifications/controller.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';
import 'package:todaykeyword/app/modules/post/detail/view.dart';
import 'package:todaykeyword/app/modules/widgets/custom_network_image.dart';

final boldStyle = TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.w700, color: Colors.black);
final normalStyle = TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.w400, color: Colors.black);

class Notifications extends GetView<NotificationController> {
  const Notifications({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(NotificationController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Notification'),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 2.5.wp),
            child: IconButton(
              icon: Icon(Icons.more_horiz, color: Colors.black, size: 6.5.wp),
              onPressed: () {},
            ),
          ),
        ],
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: controller.obx(
        (state)=> ListView.builder(
          shrinkWrap: true,
          itemBuilder: (context, index) => GestureDetector(
            onTap: (){
              Get.to(()=>PostDetail(heroTag: controller.notifications[index].post.id, postModelId: controller.notifications[index].post.id));
            },
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 5.0.wp, left: 4.0.wp),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 5.0.wp,
                        backgroundImage: NetworkImage(controller.notifications[index].sender.avatar!),
                      ),
                      SizedBox(
                        width: 2.0.wp,
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: controller.notifications[index].sender.nickname,
                            style: boldStyle,
                            children: [
                              TextSpan(text: '님이 ${controller.notifications[index].type}에 ${controller.notifications[index].message} ', style: normalStyle),
                              TextSpan(
                                text: PostController.formatCreatedAt(controller.notifications[index].createdAt),
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11.0.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 2.0.wp,
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2.0.wp),
                        child: SizedBox(
                          width: 14.0.wp,
                          child: CustomNetworkImage(
                            imageUrl: storage + controller.notifications[index].post.imageUrls!.first,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
              ],
            ),
          ),
          itemCount: controller.notifications.length,
        ), onLoading: const Center(child: CupertinoActivityIndicator()),
      ),
    );
  }
}
