import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/core/utils/extentions.dart';
import 'package:todaykeyword/app/data/services/user_service.dart';
import 'package:todaykeyword/app/modules/main/home/notifications/view.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

final List<String> imageList = <String>[
  'https://health.chosun.com/site/data/img_dir/2022/02/11/2022021100946_0.jpg',
  'https://health.chosun.com/site/data/img_dir/2022/02/11/2022021100946_0.jpg',
  'https://health.chosun.com/site/data/img_dir/2022/02/11/2022021100946_0.jpg',
  'https://health.chosun.com/site/data/img_dir/2022/02/11/2022021100946_0.jpg',
  'https://health.chosun.com/site/data/img_dir/2022/02/11/2022021100946_0.jpg',
];


final List<String> restaurantname2 = <String>[
  '맘스터치 강남대점',
  '본죽 강남대점',
  '노이파스타 강남대점',
  '이디야 강남대점',
  '보영만두 강남대점',
];

final List<String> restaurantname = <String>[
  '에이바우트 강남대점',
  '레볼루션',
  '콩쭈',
  '이디야 강남대점',
  '보영만두 강남대점',
];

final List<String> place = <String>['용인, 기흥 | 카페', '용인, 기흥 | 식당', '용인, 기흥 | 식당', '용인, 기흥 | 카페', '용인, 기흥 | 식당'];
final List<double> ratingNum = <double>[4.9, 4.5, 3.9, 4.2, 4.8, 5.0];

final List<String> foodList = <String>[
  "assets/images/food1.jpg",
  'assets/images/food2.jpg',
  'assets/images/food3.jpg',
  'assets/images/food4.jpg',
  'assets/images/food5.jpg'
];

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CupertinoColors.white,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 2.5.wp),
            child: IconButton( onPressed: () {
              Get.to(()=>const Notifications());
            }, icon: Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset("assets/icons/alarm.svg", width: 5.0.wp),
                Positioned(
                  right: -1.3.wp,
                  top: -1.3.wp,
                  child: Container(
                    width: 2.0.wp,
                    height: 2.0.wp,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                      )
                    ),
                  ),
                )
              ],
            )),
          ),
        ],
      ),
      backgroundColor: CupertinoColors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildWelcome(),
              SizedBox(
                height: 10.0.wp,
              ),
              buildEvent(),
              SizedBox(
                height: 10.0.wp,
              ),
              buildNotice(),
              SizedBox(
                height: 10.0.wp,
              ),
              buildInterestKeyword(),
              SizedBox(
                height: 10.0.wp,
              ),
              buildFavoriteFood(),
              SizedBox(height: 10.0.wp,),
            ],
          ),
        ),
      ),
    );
  }

  Column buildFavoriteFood() {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 5.0.wp),
                  child: Text(
                    '내가 좋아하는 음식',
                    style: TextStyle(
                      fontSize: 15.0.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 3.0.wp,
                ),
                SizedBox(
                  height: 50.0.wp,
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding:  EdgeInsets.symmetric(horizontal: 5.0.wp),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) => ClipRRect(
                      borderRadius: BorderRadius.circular(3.0.wp),
                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              print('click');
                            },
                            child: SizedBox(
                              child: Image.asset(
                                foodList.elementAt(index),
                                width: 50.0.wp,
                                height: 50.0.wp,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            width: 50.0.wp,
                            height: 15.0.wp,
                            bottom: 0.0.wp,
                            child: Container(
                              decoration: BoxDecoration(color: Colors.black38),
                              child: Padding(
                                padding: const EdgeInsets.all(7.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      restaurantname2.elementAt(index),
                                      style: TextStyle(color: Colors.white, fontSize: 15),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          place.elementAt(index),
                                          style: TextStyle(fontSize: 10, color: Colors.white),
                                        ),
                                        SizedBox(
                                          width: 18.0.wp,
                                        ),
                                        RatingBarIndicator(
                                          rating: 1.0,
                                          itemBuilder: (context, index) => Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                          ),
                                          itemCount: 1,
                                          itemSize: 14,
                                        ),
                                        SizedBox(
                                          width: 1.0.wp,
                                        ),
                                        Text(
                                          '${ratingNum[index]}',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    separatorBuilder: (BuildContext context, int index) => SizedBox(
                      width: 6.0.wp,
                    ),
                    itemCount: restaurantname2.length,
                  ),
                ),
              ],
            );
  }

  Column buildInterestKeyword() {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
                  child: Text(
                    '관심 키워드',
                    style: TextStyle(
                      fontSize: 15.0.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 3.0.wp,
                ),
                SizedBox(
                  height: 50.0.wp,
                  child: ListView.separated(
                    padding:  EdgeInsets.symmetric(horizontal: 5.0.wp),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) => ClipRRect(
                      borderRadius: BorderRadius.circular(3.0.wp),
                      child: Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              print('click');
                            },
                            child: SizedBox(
                              child: Image.asset(
                                foodList.elementAt(index),
                                width: 50.0.wp,
                                height: 50.0.wp,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            width: 50.0.wp,
                            height: 15.0.wp,
                            bottom: 0.0.wp,
                            child: Container(
                              decoration: BoxDecoration(color: Colors.black38),
                              child: Padding(
                                padding: const EdgeInsets.all(7.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      restaurantname.elementAt(index),
                                      style: TextStyle(color: Colors.white, fontSize: 15),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          place.elementAt(index),
                                          style: TextStyle(fontSize: 10, color: Colors.white),
                                        ),
                                        SizedBox(
                                          width: 18.0.wp,
                                        ),
                                        RatingBarIndicator(
                                          rating: 1.0,
                                          itemBuilder: (context, index) => Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                          ),
                                          itemCount: 1,
                                          itemSize: 14,
                                        ),
                                        SizedBox(
                                          width: 1.0.wp,
                                        ),
                                        Text(
                                          '${ratingNum[index]}',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    separatorBuilder: (BuildContext context, int index) => SizedBox(
                      width: 6.0.wp,
                    ),
                    itemCount: restaurantname.length,
                  ),
                ),
              ],
            );
  }

  SizedBox buildNotice() {
    return SizedBox(
              height: 70.0.wp,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: (){
                      Get.toNamed('/hot-place');
                    },
                    child: Hero(
                      tag: "hot-place",
                      child: Material(
                        type: MaterialType.transparency,
                        child: Container(
                          width: 60.0.wp,
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(3.0.wp),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 10.0.wp,
                                left: 5.0.wp,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "오늘의 키워드",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13.0.sp,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.0.wp,
                                    ),
                                    Text(
                                      "금주의\n핫플레이스",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20.0.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: SvgPicture.asset(
                                  "assets/icons/heart_ping.svg",
                                  width: 30.0.wp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5.0.wp,
                  ),
                  Container(
                    width: 60.0.wp,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: const NetworkImage(
                          'http://web.kangnam.ac.kr/comm/cmnFile/image.do?encSvrFileNm=8f099e0ed1417e2a088a7a1d85b2cfafae5382b879d386e48cc85ce6fc12afed287fd06334a328027709c18e05952934909bb1da4e142d87ae367644a9b713b0',
                        ),
                        colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.srcOver),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(3.0.wp),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 5.0.wp,
                          left: 5.0.wp,
                          child: Text(
                            "강남대학교\n제휴 음식점",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20.0.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
  }

  Padding buildEvent() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 5.0.wp, vertical: 5.0.wp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2.0.wp),
          border: Border.all(color: Colors.white, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 1.0.wp,
              blurRadius: 2.0.wp,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '오픈기념 이벤트',
                  style: TextStyle(
                    fontSize: 13.0.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(
                  height: 1.0.wp,
                ),
                Text(
                  '베스트 리뷰 중 추첨을 통해 스타벅스 기프티콘',
                  style: TextStyle(fontSize: 9.0.sp, color: Colors.black, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            Container(
              height: 8.0.wp,
              width: 15.0.wp,
              decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(2.5.wp),
                  border: Border.all(
                    color: Colors.white,
                  ),), alignment: Alignment.center,
              child: Center(
                child: Text(
                  '이벤트',
                  style: TextStyle(color: Colors.white, fontSize: 11.0.sp, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding buildWelcome() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.0.wp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${UserService().user.nickname}님\n뭐 먹을지 고민이시라면',
            style: TextStyle(fontSize: 16.0.sp, fontWeight: FontWeight.w500),
          ),
          Row(
            children: [
              Text(
                '오늘의 키워드',
                style: TextStyle(fontSize: 16.0.sp, fontWeight: FontWeight.bold),
              ),
              Text(
                '가 도와줄게요',
                style: TextStyle(
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
