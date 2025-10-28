import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/models/comment_model.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/post/comment/controller.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';

class Comment extends GetView<CommentController> {
  Comment({Key? key}) : super(key: key);
  final dropDownItemStyle = TextStyle(fontSize: 13.0.sp);

  @override
  Widget build(BuildContext context) {
    Get.put(CommentController());
    return GestureDetector(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Column(
            children: [
              Text(
                '${controller.postModel.owner!.nickname}님의 게시글',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.0.sp),
              ),
              Text(
                controller.postModel.marker!.store,
                style: TextStyle(
                    fontSize: 9.0.sp,
                    fontWeight: FontWeight.w400
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: buildComments()),
              buildCommentInput(),
            ],
          ),
        ),
      ),
    );
  }

  Container buildCommentInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey[300]!))),
      height: 15.0.wp,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.0.wp),
        child: Row(
          children: [
            CircleAvatar(
              radius: 5.0.wp,
              backgroundImage: const NetworkImage(
                'https://www.business2community.com/wp-content/uploads/2017/08/blank-profile-picture-973460_640.png',
              ),
            ),
            SizedBox(
              width: 2.0.wp,
            ),
            Expanded(
              child: Obx(
                () => TextFormField(
                  focusNode: controller.textFieldFocusNode,
                  controller: controller.commentController,
                  style: TextStyle(
                    fontSize: 11.0.sp,
                  ),
                  maxLength: 100,
                  onFieldSubmitted: (value) => controller.postCreateComment(),
                  decoration: InputDecoration(
                    counterText: '',
                    isCollapsed: true,
                    hintText: controller.selectedParentComment.isEmpty ? '댓글을 입력해주세요' : '대댓글을 입력해주세요.',
                    prefixIcon: controller.selectedParentComment.isEmpty
                        ? null
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
                            child: Material(
                              color: Colors.orange.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(5.0.wp),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
                                child: SizedBox(
                                  height: 6.0.wp,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '@${controller.comments[controller.selectedParentIndex.value!].owner.nickname}',
                                        style: TextStyle(color: Colors.white, fontSize: 9.0.sp),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                    prefixIconConstraints: BoxConstraints(maxWidth: 25.0.wp, minWidth: 0),
                    contentPadding: EdgeInsets.symmetric(horizontal: 4.0.wp, vertical: 2.5.wp),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10.0.wp),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10.0.wp),
                    ),
                    suffix: GestureDetector(
                      onTap: () async {
                        await controller.postCreateComment();
                      },
                      child: Text(
                        '게시',
                        style: TextStyle(color: Colors.blue, fontSize: 11.0.sp, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildComments() {
    return GetBuilder<CommentController>(builder: (controller) {
      return ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 5.0.wp, horizontal: 5.0.wp),
        separatorBuilder: (context, index) => Column(
          children: [
            const Divider(),
            SizedBox(
              height: 2.0.wp,
            ),
          ],
        ),
        itemBuilder: (BuildContext context, int index) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            buildComment(controller.comments[index], index),
            if (controller.comments[index].childComments.isNotEmpty)
              Column(
                children: [
                  const Divider(),
                  SizedBox(
                    height: 2.0.wp,
                  ),
                ],
              ),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(left: 10.0.wp),
              shrinkWrap: true,
              separatorBuilder: (context, index) => Column(
                children: [
                  const Divider(),
                  SizedBox(
                    height: 2.0.wp,
                  ),
                ],
              ),
              itemBuilder: (BuildContext context, int childIndex) => buildComment(controller.comments[index].childComments[childIndex], index, true),
              itemCount: controller.comments[index].childComments.length,
            )
          ],
        ),
        itemCount: controller.comments.length,
      );
    });
  }

  Widget buildComment(CommentModel comment, int index, [isChild = false]) {
    if (comment.isDeleted) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '* 삭제된 댓글입니다.',
            style: TextStyle(
              fontSize: 11.0.sp,
            ),
          ),
          SizedBox(
            height: 2.0.wp,
          ),
        ],
      );
    }
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            CircleAvatar(
              radius: 4.0.wp,
              backgroundImage: const NetworkImage('https://www.business2community.com/wp-content/uploads/2017/08/blank-profile-picture-973460_640.png'),
            ),
            SizedBox(
              width: 2.0.wp,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  comment.owner.nickname,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 11.0.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 0.5.wp,
                ),
                Text(comment.owner.univ, style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500, fontSize: 9.0.sp)),
              ],
            ),
            const Spacer(),
            Container(
                width: 30.0.wp,
                height: 7.0.wp,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(2.0.wp),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        child: comment.like.contains(UserService().user.id)
                            ? Icon(CupertinoIcons.heart_fill, size: 5.0.wp, color: Colors.redAccent)
                            : Icon(CupertinoIcons.heart, size: 5.0.wp, color: Colors.black),
                        onTap: () async {
                          comment.like = await controller.patchCommentLike(comment.id);
                          controller.update();
                        },
                      ),
                    ),
                    const VerticalDivider(
                      color: Colors.grey,
                      width: 1,
                    ),
                    Expanded(
                      child: GestureDetector(
                        child: Icon(
                          CupertinoIcons.bubble_left_bubble_right,
                          color: Colors.black,
                          size: 5.0.wp,
                        ),
                        onTap: () {
                          Get.snackbar('대댓글 달기로 변경합니다.', '모드 체인지!');
                          controller.selectedParentComment.value = isChild ? comment.parentComment! : comment.id;
                          controller.selectedParentIndex.value = index;
                          controller.textFieldFocusNode.requestFocus();

                        },
                      ),
                    ),
                    const VerticalDivider(
                      color: Colors.grey,
                      width: 1,
                    ),
                    commentMenu(comment, Colors.black),
                  ],
                ))
          ],
        ),
        SizedBox(height: 1.0.wp,),
        Padding(
          padding: EdgeInsets.only(left: 10.0.wp, right: 5.0.wp),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    comment.comment,
                    style: TextStyle(color: Colors.black, fontSize: 11.0.sp),
                  ),
                  SizedBox(
                    height: 1.0.wp,
                  ),
                  SizedBox(
                    height: 1.0.wp,
                  ),
                ],
              ),
              SizedBox(height: 1.0.wp,),
              Row(
                children: [
                  Text(
                    PostController.formatCreatedAt(comment.createdAt).isEmpty ? '방금' : PostController.formatCreatedAt(comment.createdAt),
                    style: TextStyle(fontSize: 9.0.sp, color: Colors.grey),
                  ),
                  SizedBox(width: 2.0.wp),
                  Icon(CupertinoIcons.heart, color: Colors.redAccent, size: 9.0.sp),
                  SizedBox(width: 1.0.wp),
                  Text(comment.like.length.toString(), style: TextStyle(color: Colors.redAccent, fontSize: 9.0.sp)),
                ],
              ),

            ],
          ),
        ),
      ],
    );
  }

  Widget commentMenu(CommentModel comment, Color color) {
    return Expanded(
      child: PopupMenuButton(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5.0.wp))),
        child: Icon(
          Icons.more_vert,
          color: color,
          size: 5.0.wp,
        ),
        itemBuilder: (context) {
          return [
            if (UserService().user.id == comment.owner.id)
              PopupMenuItem<int>(
                value: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "댓글 삭제",
                      style: dropDownItemStyle,
                    ),
                    SizedBox(
                      width: 2.0.wp,
                    ),
                    Icon(
                      CupertinoIcons.trash,
                      size: 13.0.sp,
                    ),
                  ],
                ),
              ),
            if (UserService().user.id == comment.owner.id)
              PopupMenuItem<int>(
                value: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "댓글 수정",
                      style: dropDownItemStyle,
                    ),
                    SizedBox(
                      width: 2.0.wp,
                    ),
                    Icon(
                      CupertinoIcons.pencil_outline,
                      size: 13.0.sp,
                    ),
                  ],
                ),
              ),
            PopupMenuItem<int>(
              value: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "신고하기",
                    style: dropDownItemStyle,
                  ),
                  SizedBox(
                    width: 2.0.wp,
                  ),
                  Icon(
                    Icons.report_problem_outlined,
                    size: 13.0.sp,
                  ),
                ],
              ),
            ),
          ];
        },
        onSelected: (value) {
          if (value == 0) {
            controller.deleteComment(comment.id);
          } else if (value == 1) {
            print("Settings menu is selected.");
          } else if (value == 2) {
            print("Report button is selected.");
          }
        },
      ),
    );
  }
}
