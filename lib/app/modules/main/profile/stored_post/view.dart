import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/modules/main/profile/stored_post//controller.dart';
import 'package:todaykeyword/app/modules/post/detail/view.dart';

class StoredPost extends GetView<StoredPostController> {
  const StoredPost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(StoredPostController());
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("게시글 보관", style: TextStyle(fontSize: 15.0.sp),),
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(CupertinoIcons.arrow_left),
            color: Colors.black87,
          ),
        ),
        body: Obx(
          () => GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.0,
            ),
            itemBuilder: (context, index) => GestureDetector(
              onTap: (){
                Get.to(()=>PostDetail(heroTag: '', postModelId: controller.posts[index].id,));
              },
              child: Container(
                padding: const EdgeInsets.all(1),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4.0.wp),
                  child: Image.network(
                    //active, deleted, stored
                    storage + controller.posts[index].imageUrls!.first,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            itemCount: controller.posts.length,
          ),
        ));
  }
}
