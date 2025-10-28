import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/data/providers/home/home_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MarkerSelectorController extends GetxController{
  late WebViewController webViewController;
  late Position geolocation;
  final markers = <MarkerModel>[].obs;

  @override
  Future<void> onInit() async {
    Position position = await _determinePosition();
    geolocation = position;
    super.onInit();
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
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  Future<void> getMarkers() async {
    final response = await Get.find<HomeProvider>().getMarker();
    final markerModelList = response.body.map<MarkerModel>((e)=> MarkerModel.fromJson(e)).toList();
    markers.assignAll(markerModelList);
    final markersToJson = markers.map((marker) => jsonEncode(marker.toJson())).toList();
    webViewController.runJavascript('setMarkers($markersToJson)');
  }

  Future<void> getPostsFromMarker(MarkerModel markerModel) async {
    await Get.find<HomeProvider>().getPostsFromMarker(markerModel.id);
  }
}