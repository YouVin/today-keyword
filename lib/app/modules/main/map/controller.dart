import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/data/models/post_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/material.dart';

enum StateValue { loading, empty, success, error, none }

class MapViewerController extends GetxController {
  final List<Map<String, dynamic>> searchLocate = [
    {"name": "보영만두 강남대점", "category": "식당"},
    {"name": "분식백화점 강남대점", "category": "식당"},
    {"name": "맘스터치 강남대점", "category": "식당"},
  ];
  final List<String> category = <String>[
    '식당',
    '카페',
    '술집',
  ].obs;
  final List<String> lowcategory =
      <String>['족발·보쌈', '찜·탕·찌개', '돈까스·회·일식', '고기·구이', '피자', '야식', '치킨', '양식', '아시안', '백반·죽·국수', '도시락', '분식', '패스트푸드', '카페·디저트'].obs;
  final List<String> keywordlist = <String>['매장이 청결한', '데이트하기 조은', '가성비 좋은'].obs;
  final List<String> username = <String>['기울어진 찬호', '손가락 살인마 리자노'];
  final List<String> review = <String>[
    '떡만둣국 맛있네요! 둘이 먹다 한 명 때려죽일 맛이에요!',
    '오픈할 때 와보고 정말 오랜만에 추억 생각하며 방문했어요. 사장님이 바뀐 건지 모르겠지만 자주 사용하고 먹는 간장통 뚜껑 보고 경악을 금치 못했습니다. 이정도 놀음이면 얼마나 안씻은 건지...'
  ];

  final List<String> listname = <String>[
    '경기 용인시 기흥구 강남로 3 강남앤플러스',
    '09:00-21:00  ~ 수, 목 휴무',
    '기흥 강남대 맛집 매운 쫄면 만두 분식 보영만두',
    '리뷰에 등록된 메뉴',
    '#떡볶이 #라면 #김밥 #쫄면 #고기만두 #김치만두 #떡볶이 #라면 #김밥 #쫄면 #고기만두 #김치만두 ...',
  ];

  final TextEditingController textEditingController = TextEditingController();
  final selectedKeywords = <String>[].obs;
  final scrollController = ScrollController();
  late WebViewController webViewController;
  final searchState = StateValue.none.obs;
  late Position geolocation;
  final markers = <MarkerModel>[].obs;
  final posts = <PostModel>[].obs;
  final locateInfo = Rxn<Map<String, dynamic>>();

  //search controller
  final provider = Get.find<HomeProvider>();
  Timer? _timer;

  Future<void> search(String search) async {
    final response = await provider.getSearch(search, "marker");
    if (response.statusCode == 200) {
      if (response.body.isEmpty) {
        searchState.value = StateValue.empty;
        return;
      }
      markers.assignAll(response.body.map<MarkerModel>((marker) => MarkerModel.fromJson(marker)).toList());
      searchState.value = StateValue.success;
      return;
    }
    searchState.value = StateValue.error;
    return;
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  @override
  Future<void> onInit() async {
    Position position = await _determinePosition();
    geolocation = position;
    textEditingController.addListener(() {
      searchState.value = StateValue.loading;
      _timer?.cancel();
      _timer = Timer(const Duration(seconds: 1), () {
        search(textEditingController.value.text);
      });
      update();
    });
    super.onInit();
  }

  @override
  void onClose() {}

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> createMarker(String lat, String lng, String category, String store, String address) async {
    final response = await Get.find<HomeProvider>().createMarker(lat, lng, category, store, address);
    if (response.statusCode == 200) {
      print("✅ 마커 생성 완료");
      print(response.body);
    }
  }

  Future<void> getMarkers() async {
    final response = await Get.find<HomeProvider>().getMarker();
    final markerModelList = response.body.map<MarkerModel>((e) => MarkerModel.fromJson(e)).toList();
    markers.assignAll(markerModelList);
    final markersToJson = markers.map((marker) => jsonEncode(marker.toJson())).toList();
    webViewController.runJavascript('setMarkers($markersToJson)');
  }

  Future<void> getPostsFromMarker(MarkerModel markerModel) async {
    await Get.find<HomeProvider>().getPostsFromMarker(markerModel.id);
  }

  Future<void> setGeolocation() async {
    String locationJson = '{"latitude": ${geolocation.latitude},"longitude":${geolocation.longitude}}';
    await webViewController.runJavascript('setGeolocation($locationJson)');
  }
}
