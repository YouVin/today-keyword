import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';

class HotPost extends StatelessWidget {
  const HotPost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> mainList = <String>[
      'lib/app/data/assets/img/cafe1.jpg',
      'lib/app/data/assets/img/cafe2.jpg',
      'lib/app/data/assets/img/cafe3.jpg',
      'lib/app/data/assets/img/restaurant1.jpg',
      'lib/app/data/assets/img/restaurant2.jpg',
      'lib/app/data/assets/img/restaurant3.jpg',
    ];
    final List<String> keywordList = <String>[
      '공부하기 좋은',
      '분위기 좋은',
      '가성비 좋은',
      '혼밥하기 좋은',
      '깔끔한',
      '매장이 청결한'
    ];
    final List<String> nameList = <String>[
      'whiteCAFE',
      'modooCAFE',
      'CafeWoo',
      '미소야',
      '미즈컨테이너',
      '피쉬스토리',
    ];

    final List<double> ratingNum = <double>[4.9, 4.5, 3.9, 4.2, 4.8, 5.0];
    final List<int> likeNum = <int>[122, 77, 65, 44, 30, 13];

    return Column(
      children: [
        Container(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: mainList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) => Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      SizedBox(
                        width: 180,
                        child: Image.asset(
                          mainList.elementAt(index),
                        ),
                      ),
                      Positioned(
                        top: 2.0.wp,
                        left: 2.0.wp,
                        child: Container(
                          padding: EdgeInsets.all(1.0.wp),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black38,
                          ),
                          child: Text(
                            keywordList[index],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 2.0.wp,
                        bottom: 2.0.wp,
                        child: Container(
                          padding: EdgeInsets.all(1.0.wp),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black26,
                          ),
                          child: Row(
                            children: [
                              RatingBarIndicator(
                                rating: 1.0,
                                itemBuilder: (context, index) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                ),
                                itemCount: 1,
                                itemSize: 15,
                              ),
                              SizedBox(
                                width: 3,
                              ),
                              Text(
                                '${ratingNum[index]}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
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
                          padding: EdgeInsets.all(1.0.wp),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black26,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.favorite,
                                color: Colors.redAccent,
                                size: 15,
                              ),
                              SizedBox(
                                width: 3,
                              ),
                              Text(
                                '${likeNum[index]}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  width: 200,
                  child: Chip(
                    backgroundColor: Colors.grey,
                    label: Text(
                      nameList[index],
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            separatorBuilder: (BuildContext context, int index) => SizedBox(
              width: 0.5.wp,
            ),
          ),
        ),
      ],
    );
  }
}
