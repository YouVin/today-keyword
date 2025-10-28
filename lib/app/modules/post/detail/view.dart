import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/models/comment_model.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';
import 'package:todaykeyword/app/modules/post/detail/controller.dart';

class PostDetail extends GetView<PostDetailController> {
  PostDetail({Key? key, required this.heroTag, required this.postModelId}) : super(key: key);
  final String postModelId;
  final String heroTag;
  final dropDownItemStyle = TextStyle(fontSize: 13.0.sp);

  bool isLikeCondition() {
    return controller.postModel.value.like!.contains(UserService().user.id);
  }

  bool isBookmarkCondition() {
    return UserService().user.bookmarkPosts.contains(controller.postModel.value.id);
  }

  @override
  Widget build(BuildContext context) {
    Get.put(PostDetailController(postModelId));
    return GestureDetector(
      onTap: () {
        Get.focusScope?.unfocus();
        controller.cancelReply(controller.selectedParentComment.isEmpty);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: controller.obx(
            (state) => Column(
              children: [
                Expanded(
                  child: CustomScrollView(
                    controller: controller.scrollController,
                    slivers: [
                      buildAppbar(),
                      buildBody(),
                    ],
                  ),
                ),
                buildCommentInput(),
              ],
            ), onLoading: const Center(child: CupertinoActivityIndicator()),
          ),
        ),
      ),
    );
  }

  SliverList buildBody() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, int index) {
          return Padding(
            padding: EdgeInsets.fromLTRB(5.0.wp, 2.5.wp, 5.0.wp, 5.0.wp),
            child: GetBuilder<PostDetailController>(builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildOwner(),
                  SizedBox(
                    height: 1.0.wp,
                  ),
                  const Divider(color: Colors.grey),
                  SizedBox(
                    height: 1.0.wp,
                  ),
                  buildInform(),
                  SizedBox(
                    height: 5.0.wp,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '댓글 (${controller.countCommentLength()})',
                        style: TextStyle(
                          fontSize: 11.0.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      buildComments(),
                    ],
                  )
                ],
              );
            }),
          );
        },
        childCount: 1,
      ),
    );
  }

  Row buildOwner() {
    return Row(
      children: [
        CircleAvatar(
            radius: 5.0.wp,
            backgroundImage: const NetworkImage(
                "https://i.pinimg.com/550x/12/2e/ba/122eba7ccd3923c06bcc11307f8147a7.jpg")),
        SizedBox(width: 2.0.wp),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              controller.postModel.value.owner!.nickname,
              style: TextStyle(
                color: Colors.black,
                fontSize: 11.0.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(controller.postModel.value.owner!.univ,
                style: TextStyle(fontSize: 9.0.sp, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Row buildRating() {
    return Row(
      children: [
        RatingBarIndicator(
          rating: controller.postModel.value.rating!,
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
        Text(
          controller.postModel.value.rating.toString(),
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
            fontSize: 14.0.sp,
          ),
        ),
      ],
    );
  }

  Obx buildAppbar() {
    return Obx(
      () => SliverAppBar(
        pinned: true,
        snap: false,
        title: controller.isSliverAppBarExpanded.value
            ? null
            : Column(
                children: [
                  Text(
                    '${controller.postModel.value.owner!.nickname}님의 게시글',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 11.0.sp),
                  ),
                  Text(
                    controller.postModel.value.marker!.store,
                    style: TextStyle(
                        fontSize: 9.0.sp, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
        actions: [
          if (!controller.isSliverAppBarExpanded.value)
            buildPopupMenu(Colors.black),
        ],
        floating: false,
        automaticallyImplyLeading: false,
        leading: controller.isSliverAppBarExpanded.value
            ? null
            : GestureDetector(
                onTap: () => Get.back(result: controller.postModel),
                child: const Icon(
                  CupertinoIcons.chevron_left,
                ),
              ),
        expandedHeight: 100.0.wp,
        flexibleSpace: FlexibleSpaceBar(
          background: buildImage(),
        ),
      ),
    );
  }

  Widget buildPopupMenu(Color color) {
    return PopupMenuButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.0.wp),
      ),
      padding: EdgeInsets.zero,
      icon: Icon(
        Icons.adaptive.more,
        color: color,
        size: 8.0.wp,
      ),
      itemBuilder: (context) {
        return [
          if (UserService().user.id == controller.postModel.value.owner!.id)
            PopupMenuItem<int>(
              value: 0,
              padding: EdgeInsets.symmetric(horizontal: 4.0.wp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "게시글 삭제",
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
          if (UserService().user.id == controller.postModel.value.owner!.id)
            PopupMenuItem<int>(
              value: 1,
              padding: EdgeInsets.symmetric(horizontal: 4.0.wp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "게시글 보관",
                    style: dropDownItemStyle,
                  ),
                  SizedBox(
                    width: 2.0.wp,
                  ),
                  Icon(
                    CupertinoIcons.tray_arrow_down,
                    size: 13.0.sp,
                  ),
                ],
              ),
            ),
          if (UserService().user.id == controller.postModel.value.owner!.id)
            PopupMenuItem<int>(
              value: 2,
              padding: EdgeInsets.symmetric(horizontal: 4.0.wp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "게시글 수정",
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
          if (UserService().user.id != controller.postModel.value.owner!.id)
            PopupMenuItem<int>(
            value: 3,
            padding: EdgeInsets.symmetric(horizontal: 4.0.wp),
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
          controller.deletePost();
        } else if (value == 1) {
          controller.patchStoredPost();
        }
      },
    );
  }


  Widget commentMenu(CommentModel comment, Color color) {
    return Expanded(
      child: PopupMenuButton(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0.wp))),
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

  Widget buildComments() {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(vertical: 2.0.wp),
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
            itemBuilder: (BuildContext context, int childIndex) => buildComment(
                controller.comments[index].childComments[childIndex],
                index,
                true),
            itemCount: controller.comments[index].childComments.length,
          )
        ],
      ),
      itemCount: controller.comments.length,
    );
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


  Widget buildImage() {
    return Stack(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.all(2.5.wp),
          child: AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4.0.wp),
              child: PageView.builder(
                controller: controller.pageController,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) => Hero(
                  tag: heroTag,
                  child: Image.network(
                    storage + controller.postModel.value.imageUrls![index],
                    fit: BoxFit.cover,
                    width: Get.width,
                  ),
                ),
                itemCount: controller.postModel.value.imageUrls!.length,
              ),
            ),
          ),
        ),
        Positioned(
          left: 5.0.wp,
          bottom: 5.0.wp,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildRating(),
              SizedBox(
                height: 2.0.wp,
              ),
              SmoothPageIndicator(
                controller: controller.pageController,
                count: controller.postModel.value.imageUrls!.length,
                effect: ExpandingDotsEffect(
                    dotHeight: 2.0.wp,
                    dotWidth: 2.0.wp,
                    dotColor: Colors.grey,
                    activeDotColor: Colors.white),
              ),
            ],
          ),
        ),
        Positioned(
          top: 5.0.wp,
          left: 5.0.wp,
          child: GestureDetector(
            onTap: () {
              Get.back(result: controller.postModel);
            },
            child: Container(
              width: 10.0.wp,
              height: 10.0.wp,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Colors.black38,
                shape: BoxShape.circle,
              ),
              child: Icon(
                CupertinoIcons.chevron_left,
                color: Colors.white,
                size: 5.0.wp,
              ),
            ),
          ),
        ),
        Positioned(
          top: 5.0.wp,
          right: 5.0.wp,
          child: Container(
            width: 10.0.wp,
            height: 10.0.wp,
            decoration: const BoxDecoration(
              color: Colors.black38,
              shape: BoxShape.circle,
            ),
            child: buildPopupMenu(Colors.white),
          ),
        ),
      ],
    );
  }

  Container buildCommentInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[300]!))),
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
                    hintText: controller.selectedParentComment.isEmpty
                        ? '댓글을 입력해주세요'
                        : '대댓글을 입력해주세요.',
                    prefixIcon: controller.selectedParentComment.isEmpty
                        ? null
                        : Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
                            child: Material(
                              color: Colors.orange.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(5.0.wp),
                              child: Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 2.0.wp),
                                child: SizedBox(
                                  height: 6.0.wp,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '@${controller.comments[controller.selectedParentIndex.value!].owner.nickname}',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 9.0.sp),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                    prefixIconConstraints:
                        BoxConstraints(maxWidth: 25.0.wp, minWidth: 0),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 4.0.wp, vertical: 2.5.wp),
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
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.w500),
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

  Widget buildInform() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  controller.postModel.value.marker!.store,
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 13.0.sp,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  PostController.formatCreatedAt(
                      controller.postModel.value.createdAt!),
                  style: TextStyle(fontSize: 11.0.sp, color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 1.0.wp),
            Text(
              '${controller.postModel.value.marker!.category.title} | ${controller.postModel.value.marker!.address}',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 11.0.sp,
              ),
            ),
            SizedBox(height: 5.0.wp),
            Text(
              controller.postModel.value.review!,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 13.0.sp,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5.0.wp),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 3.0.wp, vertical: 1.0.wp),
              decoration: BoxDecoration(
                color: const Color(0xffffdb72),
                borderRadius: BorderRadius.circular(1.5.wp),
              ),
              child: Text(
                controller.postModel.value.keywords!.first.title,
                style:
                    TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 1.0.wp),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    child: controller.postModel.value.like!.isNotEmpty
                        ? Text(
                            '${controller.postModel.value.like!.length}명이 좋아합니다',
                            style: TextStyle(
                                fontSize: 11.0.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade500),
                          )
                        : const Spacer()),
                Row(
                  children: [
                    GestureDetector(
                        onTap: () async {
                          await controller.patchLike();
                        },
                        child: Icon(
                          isLikeCondition()
                              ? CupertinoIcons.suit_heart_fill
                              : CupertinoIcons.heart,
                          size: 8.0.wp,
                          color: isLikeCondition() ? Colors.red : Colors.black,
                        )),
                    SizedBox(width: 2.0.wp),
                    GestureDetector(
                      onTap: () async {
                        await controller.patchBookmark();
                      },
                      child: Icon(
                        isBookmarkCondition()
                            ? CupertinoIcons.bookmark_fill
                            : CupertinoIcons.bookmark,
                        size: 8.0.wp,
                        color:
                            isBookmarkCondition() ? Colors.amber : Colors.black,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        )
      ],
    );
  }
}
