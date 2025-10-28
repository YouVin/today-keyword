import 'package:todaykeyword/app/data/models/category_model.dart';

class MarkerModel {
  MarkerModel({
    required this.position,
    required this.id,
    required this.store,
    required this.address,
    required this.category,
    required this.state,
  });
  late final PositionModel position;
  late final String id;
  late final String store;
  late final String address;
  late final CategoryModel category;
  late final String subCategory;
  late final String state;

  MarkerModel.fromJson(Map<String, dynamic> json){
    position = PositionModel.fromJson(json['position']);
    id = json['_id'];
    store = json['store'];
    address = json['address'];
    category = CategoryModel.fromJson(json['category']);
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['position'] = position.toJson();
    data['_id'] = id;
    data['store'] = store;
    data['address'] = address;
    data['category'] = category.toJson();
    data['state'] = state;
    return data;
  }
}

class PositionModel {
  PositionModel({
    required this.lat,
    required this.lng,
  });
  late final double lat;
  late final double lng;

  PositionModel.fromJson(Map<String, dynamic> json){
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
}

