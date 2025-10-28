import 'package:flutter/cupertino.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/main/community/review/view.dart';
import 'package:todaykeyword/app/modules/post/comment/view.dart';
import 'package:todaykeyword/app/modules/post/controller.dart';
import 'package:todaykeyword/app/modules/post/detail/view.dart';

class PostLarge extends StatefulWidget {
  const PostLarge({Key? key, required this.postModel, required this.imageSize}) : super(key: key);
  final double imageSize;
  final PostModel postModel;

  @override
  State<PostLarge> createState() => _PostLargeState();
}

class _PostLargeState extends State<PostLarge> {
  late PostModel postModel;
  final iconLabelStyle = TextStyle(fontSize: 9.0.sp, color: Colors.white);
  final dropDownItemStyle = TextStyle(fontSize: 11.0.sp);
  final controller = Get.find<PostController>();

  bool isBookmarkCondition() {
    return UserService().user.bookmarkPosts.contains(postModel.id);
  }

  bool isLikeCondition() {
    return postModel.like!.contains(UserService().user.id);
  }

  @override
  void initState() {
    postModel = widget.postModel;
    super.initState();
  }

  @override
  build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(5.0.wp, 2.0.wp, 2.0.wp, 2.0.wp),
          child: Row(
            children: [
              CircleAvatar(radius: 5.0.wp, backgroundImage: NetworkImage(postModel.owner!.avatar!)),
              SizedBox(width: 2.0.wp),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    postModel.owner!.nickname,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 11.0.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(postModel.owner!.univ, style: TextStyle(fontSize: 9.0.sp, color: Colors.grey)),
                ],
              ),
              const Spacer(),
              buildPopupMenu(),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
          child: Stack(
            children: [
              Hero(
                tag: postModel.id,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5.0.wp),
                    child: Image.network(
                      storage + postModel.imageUrls!.first,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 3.0.wp,
                left: 3.0.wp,
                child: Row(
                  children: [
                    RatingBarIndicator(
                      rating: postModel.rating!,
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
                      postModel.rating.toString(),
                      style: TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        buildInform(),
      ],
    );
  }

  Widget buildInform() {
    return Padding(
      padding: EdgeInsets.all(5.0.wp),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    postModel.marker!.store,
                    style: TextStyle(color: Colors.black, fontSize: 13.0.sp, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    PostController.formatCreatedAt(postModel.createdAt!),
                    style: TextStyle(fontSize: 11.0.sp, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 1.0.wp),
              Text(
                '${postModel.marker!.category.title} | ${postModel.marker!.address}',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 11.0.sp,
                ),
              ),
              SizedBox(height: 5.0.wp),
              Text(
                postModel.review!,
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
                padding: EdgeInsets.symmetric(horizontal: 3.0.wp, vertical: 1.0.wp),
                decoration: BoxDecoration(
                  color: const Color(0xffffdb72),
                  borderRadius: BorderRadius.circular(1.5.wp),
                ),
                child: Text(
                  postModel.keywords!.first.title,
                  style: TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 1.0.wp),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      padding: EdgeInsets.only(left: 1.0.wp),
                      child: postModel.like!.isNotEmpty
                          ? Text(
                              '${postModel.like!.length}명이 좋아합니다',
                              style: TextStyle(fontSize: 11.0.sp, fontWeight: FontWeight.w600, color: Colors.grey.shade500),
                            )
                          : const SizedBox.shrink()),
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () async {
                            postModel.like = await controller.patchLike(postModel.id);
                            setState(() {});
                          },
                          child: SvgPicture.asset(
                            isLikeCondition() ? "assets/icons/heart_filled.svg" : "assets/icons/heart.svg",
                            width: 6.6.wp,
                            color: isLikeCondition() ? Colors.red : Colors.black,
                          )),
                      SizedBox(width: 2.2.wp),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => Comment(), arguments: postModel);
                        },
                        child: SvgPicture.asset(
                          "assets/icons/comment.svg",
                          color: Colors.black,
                          width: 6.3.wp,
                        ),
                      ),
                      SizedBox(width: 2.7.wp),
                      GestureDetector(
                        onTap: () async {
                          UserService().user.bookmarkPosts = await controller.patchBookmark(postModel.id);
                          setState(() {});
                        },
                        child: SvgPicture.asset(
                          isBookmarkCondition() ? "assets/icons/bookmark_filled.svg" : "assets/icons/bookmark.svg",
                          width: 5.6.wp,
                          color: isBookmarkCondition() ? Colors.amber : Colors.black,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  PopupMenuButton<int> buildPopupMenu() {
    return PopupMenuButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.0.wp),
      ),
      padding: EdgeInsets.zero,
      icon: Icon(
        Icons.adaptive.more,
        color: Colors.black,
        size: 8.0.wp,
      ),
      itemBuilder: (context) {
        return [
          if (UserService().user.id == postModel.owner!.id)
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
          if (UserService().user.id == postModel.owner!.id)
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
          if (UserService().user.id == postModel.owner!.id)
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
          controller.deletePost(postModel.id);
          Review().fetch();
        } else if (value == 1) {
          controller.patchStoredPost(postModel.id);
          Review().fetch();
        }
      },
    );
  }
}
