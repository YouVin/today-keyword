import 'package:todaykeyword/app/data/models/category_model.dart';
import 'package:todaykeyword/app/data/models/marker_model.dart';
import 'package:todaykeyword/app/data/models/user_model.dart';

class PostModel {
  PostModel({
    required this.id,
  });
  MarkerModel? marker;
  List<CategoryModel>? keywords;
  late String id;
  double? rating;
  List<String>? imageUrls;
  UserModel? owner;
  String? review;
  List<String>? like;
  String? state;
  String? createdAt;
  String? updatedAt;
  List<String>? comments;

  PostModel.fromJson(Map<String, dynamic> json) {
    marker = json['marker'] != null ? MarkerModel.fromJson(json['marker']) : null;
    keywords = json['keywords'] != null ? List.from(json['keywords']).map((e)=>CategoryModel.fromJson(e)).toList() : null;
    id = json['_id'];
    imageUrls = json['imageUrls'] != null ? List.castFrom<dynamic, String>(json['imageUrls']) : null;
    owner = json['owner'] != null ? UserModel.fromJson(json['owner']) : null;
    review = json['review'];
    like = json['like'] != null ? List.castFrom<dynamic, String>(json['like']) : null;
    rating = json['rating']?.toDouble();
    state = json['state'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    comments = json['comments'] != null ? List.from(json['comments'].reversed)
        .map<String>((e) => e['id'])
        .toList() : null;

  }
}
