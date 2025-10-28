import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/core/values/domain.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/modules/widgets/custom_network_image.dart';

class PostMedium extends StatefulWidget {
  const PostMedium({Key? key, required this.postModel, required this.imageSize}) : super(key: key);
  final PostModel postModel;
  final double imageSize;

  @override
  State<PostMedium> createState() => _PostMediumState();
}

class _PostMediumState extends State<PostMedium> {
  final iconLabelStyle = TextStyle(fontSize: 9.0.sp, color: Colors.white);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            // Get.to(() => PostDetail(
            //       postModel: widget.postModel,
            //       heroTag: widget.postModel.id + 'medium',
            //     ));
          },
          child: SizedBox(
            width: widget.imageSize,
            height: widget.imageSize,
            child: Stack(
              children: [
                Hero(
                  tag: widget.postModel.id + 'medium',
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.0.wp),
                      child: CustomNetworkImage(
                        imageUrl: storage + widget.postModel.imageUrls!.first,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 2.0.wp,
                  left: 2.0.wp,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.0.wp, vertical: 1.0.wp),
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
                    padding: EdgeInsets.symmetric(horizontal: 2.0.wp, vertical: 1.0.wp),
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
                    padding: EdgeInsets.symmetric(horizontal: 2.0.wp, vertical: 1.0.wp),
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
          height: 2.0.wp,
        ),
        Container(
          alignment: Alignment.center,
          width: 35.0.wp,
          height: 6.0.wp,
          padding: EdgeInsets.symmetric(horizontal: 2.0.wp, vertical: 0.5.wp),
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(5.0.wp),
          ),
          child: Text(
            widget.postModel.marker!.store,
            style: TextStyle(color: Colors.white, fontSize: 9.0.sp),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
