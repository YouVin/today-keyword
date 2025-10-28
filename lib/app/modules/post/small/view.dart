import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todaykeyword/app/modules/post/detail/view.dart';

class PostSmall extends StatefulWidget {
  const PostSmall({Key? key, required this.postModel, required this.imageSize})
      : super(key: key);

  final PostModel postModel;
  final double imageSize;

  @override
  State<PostSmall> createState() => _PostSmallState();
}

class _PostSmallState extends State<PostSmall> {
  final iconLabelStyle = TextStyle(fontSize: 9.0.sp, color: Colors.white);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {

          },
          child: SizedBox(
            width: widget.imageSize,
            height: widget.imageSize,
            child: Stack(
              children: [
                Positioned(
                  bottom: 0,
                  child: Hero(
                    tag: widget.postModel.id + 'small',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.0.wp),
                      child: Image.network(
                        storage + widget.postModel.imageUrls!.first,
                        fit: BoxFit.cover,
                        width: widget.imageSize,
                        height: widget.imageSize,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 2.0.wp,
                  left: 2.0.wp,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 2.0.wp, vertical: 1.0.wp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.0.wp),
                      color: Colors.black38,
                    ),
                    child: Text(
                      widget.postModel.keywords!.first.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9.0.sp,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 2.0.wp,
                  bottom: 2.0.wp,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 2.0.wp, vertical: 1.0.wp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.0.wp),
                      color: Colors.black38,
                    ),
                    child: Row(
                      children: [
                        RatingBarIndicator(
                          rating: widget.postModel.rating!,
                          itemBuilder: (context, index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          itemCount: 1,
                          itemSize: 9.0.sp,
                        ),
                        SizedBox(
                          width: 1.0.wp,
                        ),
                        Text(
                          widget.postModel.rating.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.0.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 2.0.wp,
                  right: 2.0.wp,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 2.0.wp, vertical: 1.0.wp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.0.wp),
                      color: Colors.black38,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.favorite,
                          color: Colors.redAccent,
                          size: 9.0.sp,
                        ),
                        SizedBox(
                          width: 1.0.wp,
                        ),
                        Text(
                          widget.postModel.like!.length.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.0.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          width: 3.0.wp,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundImage: const NetworkImage(
                    'https://www.business2community.com/wp-content/uploads/2017/08/blank-profile-picture-973460_640.png',
                  ),
                ),
                SizedBox(
                  width: 2.0.wp,
                ),
                Material(
                  child: Text(
                    widget.postModel.owner!.email.split('@').first,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13.0.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 2.0.wp,
            ),
            buildStore(),
            SizedBox(
              height: 3.0.wp,
            ),
            Text(
              widget.postModel.review!,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 13.0.sp,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Container buildStore() {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 2.0.wp),
      height: 6.0.wp,
      decoration: BoxDecoration(
          color: const Color.fromRGBO(255, 235, 166, 1),
          borderRadius: BorderRadius.circular(10.0.wp)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SvgPicture.asset("assets/icons/ping.svg",
              width: 4.0.wp,
              height: 4.0.wp,
              color: const Color.fromRGBO(255, 210, 0, 1)),
          SizedBox(width: 1.5.wp),
          Text(widget.postModel.marker!.store,
              style: TextStyle(fontSize: 8.0.sp, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
